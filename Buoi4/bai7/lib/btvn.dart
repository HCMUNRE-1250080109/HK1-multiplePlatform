import 'dart:async';
import 'dart:convert';

import 'package:bai7/navbar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Màn hình mở rộng: Geocoding + OSRM + SQLite yêu thích.
/// Dùng RouteFinderAdvancedScreen() để mở màn hình này.
class RouteFinderAdvancedScreen extends StatefulWidget {
  const RouteFinderAdvancedScreen({super.key});

  @override
  State<RouteFinderAdvancedScreen> createState() =>
      _RouteFinderAdvancedScreenState();
}

class _PlaceSuggestion {
  const _PlaceSuggestion({required this.name, required this.position});

  final String name;
  final LatLng position;
}

class _SavedRoute {
  const _SavedRoute({
    required this.id,
    required this.startAddress,
    required this.endAddress,
    required this.startLat,
    required this.startLng,
    required this.endLat,
    required this.endLng,
    required this.mode,
    required this.distanceKm,
    required this.durationMinutes,
  });

  final int id;
  final String startAddress;
  final String endAddress;
  final double startLat;
  final double startLng;
  final double endLat;
  final double endLng;
  final String mode;
  final double distanceKm;
  final double durationMinutes;

  factory _SavedRoute.fromMap(Map<String, Object?> row) => _SavedRoute(
    id: row['id'] as int,
    startAddress: row['start_address'] as String,
    endAddress: row['end_address'] as String,
    startLat: (row['start_lat'] as num).toDouble(),
    startLng: (row['start_lng'] as num).toDouble(),
    endLat: (row['end_lat'] as num).toDouble(),
    endLng: (row['end_lng'] as num).toDouble(),
    mode: row['mode'] as String,
    distanceKm: (row['distance_km'] as num).toDouble(),
    durationMinutes: (row['duration_minutes'] as num).toDouble(),
  );
}

class _RouteDatabase {
  _RouteDatabase._();

  static final _RouteDatabase instance = _RouteDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final databaseDirectory = await getDatabasesPath();
    final databasePath = p.join(databaseDirectory, 'favorite_routes.db');
    _database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorite_routes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            start_address TEXT NOT NULL,
            end_address TEXT NOT NULL,
            start_lat REAL NOT NULL,
            start_lng REAL NOT NULL,
            end_lat REAL NOT NULL,
            end_lng REAL NOT NULL,
            mode TEXT NOT NULL,
            distance_km REAL NOT NULL,
            duration_minutes REAL NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _database!;
  }

  Future<int> insert(_SavedRoute route) async {
    final db = await database;
    return db.insert('favorite_routes', {
      'start_address': route.startAddress,
      'end_address': route.endAddress,
      'start_lat': route.startLat,
      'start_lng': route.startLng,
      'end_lat': route.endLat,
      'end_lng': route.endLng,
      'mode': route.mode,
      'distance_km': route.distanceKm,
      'duration_minutes': route.durationMinutes,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<_SavedRoute>> getAll() async {
    final db = await database;
    final rows = await db.query('favorite_routes', orderBy: 'id DESC');
    return rows.map(_SavedRoute.fromMap).toList();
  }

  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('favorite_routes', where: 'id = ?', whereArgs: [id]);
  }
}

class _RouteFinderAdvancedScreenState extends State<RouteFinderAdvancedScreen> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  final _RouteDatabase _routeDatabase = _RouteDatabase.instance;

  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(10.7769, 106.7009),
    zoom: 12,
  );

  Set<Marker> _markers = <Marker>{};
  Set<Polyline> _polylines = <Polyline>{};
  List<_PlaceSuggestion> _suggestions = <_PlaceSuggestion>[];

  LatLng? _start;
  LatLng? _end;
  LatLng? _currentLocation;
  String? _resolvedStartText;
  String? _resolvedEndText;
  String _suggestionTarget = 'end';
  String _travelMode = 'car';
  double? _distanceKm;
  double? _durationMinutes;
  bool _hasLocationPermission = false;
  bool _gettingLocation = false;
  bool _findingRoute = false;
  bool _searchingAddress = false;
  DateTime? _lastNominatimRequest;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation(asDestination: false, showMessage: false);
  }

  @override
  void dispose() {
    _startController.dispose();
    _endController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  String _coordinateText(LatLng point) =>
      '${point.latitude.toStringAsFixed(6)}, ${point.longitude.toStringAsFixed(6)}';

  LatLng? _parseCoordinates(String text) {
    final parts = text.split(',');
    if (parts.length != 2) return null;
    final lat = double.tryParse(parts[0].trim());
    final lng = double.tryParse(parts[1].trim());
    if (lat == null ||
        lng == null ||
        lat < -90 ||
        lat > 90 ||
        lng < -180 ||
        lng > 180) {
      return null;
    }
    return LatLng(lat, lng);
  }

  void _clearRoute() {
    _polylines.clear();
    _distanceKm = null;
    _durationMinutes = null;
  }

  Set<Marker> _createMarkers() {
    final markers = <Marker>{};
    if (_start != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('start'),
          position: _start!,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: const InfoWindow(title: 'Điểm xuất phát'),
        ),
      );
    }
    if (_end != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: _end!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Điểm đến'),
        ),
      );
    }
    return markers;
  }

  Future<void> _moveCamera(LatLng point) async {
    if (!_mapController.isCompleted) return;
    try {
      final controller = await _mapController.future;
      await controller.animateCamera(CameraUpdate.newLatLngZoom(point, 15));
    } catch (_) {
      // Bản đồ có thể chưa sẵn sàng.
    }
  }

  Future<void> _getCurrentLocation({
    bool asDestination = false,
    bool showMessage = true,
  }) async {
    if (mounted) setState(() => _gettingLocation = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Vui lòng bật dịch vụ định vị trên thiết bị.');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        throw Exception('Ứng dụng chưa được cấp quyền truy cập vị trí.');
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Quyền vị trí bị từ chối vĩnh viễn. Hãy bật trong Cài đặt.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final point = LatLng(position.latitude, position.longitude);
      var address = _coordinateText(point);
      try {
        address = await _reverseGeocode(point) ?? address;
      } catch (_) {
        // Nếu reverse geocoding lỗi thì vẫn dùng tọa độ hiện tại.
      }

      if (!mounted) return;
      setState(() {
        _currentLocation = point;
        _hasLocationPermission = true;
        if (asDestination) {
          _end = point;
          _endController.text = address;
          _resolvedEndText = address;
        } else {
          _start = point;
          _startController.text = address;
          _resolvedStartText = address;
        }
        _markers = _createMarkers();
        _clearRoute();
      });
      await _moveCamera(point);
      if (showMessage) {
        _message(
          asDestination
              ? 'Đã đặt vị trí hiện tại làm điểm đến.'
              : 'Đã đặt vị trí hiện tại làm điểm xuất phát.',
        );
      }
    } catch (e) {
      if (showMessage) _message(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _gettingLocation = false);
    }
  }

  Future<void> _waitForNominatimLimit() async {
    // Dịch vụ công cộng yêu cầu không gửi quá 1 yêu cầu/giây.
    final previous = _lastNominatimRequest;
    if (previous != null) {
      final elapsed = DateTime.now().difference(previous);
      if (elapsed < const Duration(milliseconds: 1100)) {
        await Future<void>.delayed(
          const Duration(milliseconds: 1100) - elapsed,
        );
      }
    }
    _lastNominatimRequest = DateTime.now();
  }

  Future<List<_PlaceSuggestion>> _geocode(String query, {int limit = 5}) async {
    final cleanQuery = query.trim();
    if (cleanQuery.isEmpty) return <_PlaceSuggestion>[];
    final coordinate = _parseCoordinates(cleanQuery);
    if (coordinate != null) {
      return <_PlaceSuggestion>[
        _PlaceSuggestion(
          name: 'Tọa độ ${_coordinateText(coordinate)}',
          position: coordinate,
        ),
      ];
    }

    await _waitForNominatimLimit();
    final searchQuery =
        cleanQuery.toLowerCase().contains('việt nam') ||
            cleanQuery.toLowerCase().contains('vietnam')
        ? cleanQuery
        : '$cleanQuery, Việt Nam';
    final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
      'q': searchQuery,
      'format': 'jsonv2',
      'limit': '$limit',
      'countrycodes': 'vn',
      'accept-language': 'vi',
    });
    final response = await http
        .get(
          uri,
          headers: const {
            'User-Agent': 'RouteFinderStudentApp/1.0 (Flutter coursework)',
            'Accept-Language': 'vi',
          },
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Geocoding trả về mã lỗi ${response.statusCode}.');
    }
    final rows = jsonDecode(response.body) as List<dynamic>;
    return rows.map((item) {
      final row = item as Map<String, dynamic>;
      return _PlaceSuggestion(
        name: row['display_name'] as String? ?? 'Địa điểm không có tên',
        position: LatLng(
          double.parse(row['lat'].toString()),
          double.parse(row['lon'].toString()),
        ),
      );
    }).toList();
  }

  Future<String?> _reverseGeocode(LatLng point) async {
    await _waitForNominatimLimit();
    final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
      'lat': '${point.latitude}',
      'lon': '${point.longitude}',
      'format': 'jsonv2',
      'accept-language': 'vi',
    });
    final response = await http
        .get(
          uri,
          headers: const {
            'User-Agent': 'RouteFinderStudentApp/1.0 (Flutter coursework)',
            'Accept-Language': 'vi',
          },
        )
        .timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) return null;
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['display_name'] as String?;
  }

  Future<void> _searchAddress(String target, String query) async {
    if (query.trim().isEmpty) {
      _message('Vui lòng nhập địa chỉ hoặc tên địa điểm cần tìm.');
      return;
    }
    setState(() {
      _searchingAddress = true;
      _suggestions = <_PlaceSuggestion>[];
      _suggestionTarget = target;
    });
    try {
      final places = await _geocode(query, limit: 5);
      if (!mounted) return;
      setState(() => _suggestions = places);
      if (places.isEmpty)
        _message('Không tìm thấy địa chỉ phù hợp. Thử nhập cụ thể hơn.');
    } catch (e) {
      _message(
        'Lỗi tìm địa chỉ: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _searchingAddress = false);
    }
  }

  void _chooseSuggestion(_PlaceSuggestion place) {
    setState(() {
      if (_suggestionTarget == 'start') {
        _start = place.position;
        _startController.text = place.name;
        _resolvedStartText = place.name;
      } else {
        _end = place.position;
        _endController.text = place.name;
        _resolvedEndText = place.name;
      }
      _suggestions = <_PlaceSuggestion>[];
      _markers = _createMarkers();
      _clearRoute();
    });
    _moveCamera(place.position);
    _message('Đã chọn địa điểm: ${place.name}');
  }

  Future<LatLng> _resolvePoint(String value, {required bool isStart}) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw Exception(
        isStart ? 'Vui lòng nhập điểm xuất phát.' : 'Vui lòng nhập điểm đến.',
      );
    }
    final parsed = _parseCoordinates(trimmed);
    if (parsed != null) return parsed;

    final oldPoint = isStart ? _start : _end;
    final oldText = isStart ? _resolvedStartText : _resolvedEndText;
    if (oldPoint != null && oldText == trimmed) return oldPoint;

    final results = await _geocode(trimmed, limit: 1);
    if (results.isEmpty) {
      throw Exception('Không tìm được tọa độ cho địa chỉ "$trimmed".');
    }
    if (isStart) {
      _start = results.first.position;
      _resolvedStartText = trimmed;
    } else {
      _end = results.first.position;
      _resolvedEndText = trimmed;
    }
    return results.first.position;
  }

  String get _modeLabel {
    switch (_travelMode) {
      case 'walking':
        return 'Đi bộ';
      case 'motorcycle':
        return 'Xe máy';
      default:
        return 'Ô tô';
    }
  }

  String get _routerBase {
    // Public OSRM instance có profile foot riêng trên routing.openstreetmap.de.
    if (_travelMode == 'walking') {
      return 'https://routing.openstreetmap.de/routed-foot/route/v1/driving';
    }
    // Dịch vụ OSRM công cộng không cung cấp profile xe máy riêng; xe máy dùng
    // profile đường bộ (car) như một phương án xấp xỉ.
    return 'https://routing.openstreetmap.de/routed-car/route/v1/driving';
  }

  Future<void> _findRoute() async {
    FocusScope.of(context).unfocus();
    setState(() => _findingRoute = true);
    try {
      final start = await _resolvePoint(_startController.text, isStart: true);
      final end = await _resolvePoint(_endController.text, isStart: false);

      final uri = Uri.parse(
        '$_routerBase/'
        '${start.longitude},${start.latitude};${end.longitude},${end.latitude}'
        '?overview=full&geometries=polyline&steps=false&alternatives=true',
      );
      final response = await http
          .get(
            uri,
            headers: const {
              'User-Agent': 'RouteFinderStudentApp/1.0 (Flutter coursework)',
            },
          )
          .timeout(const Duration(seconds: 30));
      if (response.statusCode != 200) {
        throw Exception('Máy chủ OSRM trả về mã lỗi ${response.statusCode}.');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final routes = data['routes'] as List<dynamic>?;
      if (data['code'] != 'Ok' || routes == null || routes.isEmpty) {
        throw Exception('Không tìm thấy tuyến đường. Hãy thử địa chỉ khác.');
      }

      // OSRM trả tuyến tối ưu đầu tiên theo profile; chọn tuyến có thời gian
      // nhỏ nhất trong các tuyến thay thế được trả về.
      Map<String, dynamic> bestRoute = routes.first as Map<String, dynamic>;
      for (final item in routes.skip(1)) {
        final route = item as Map<String, dynamic>;
        if ((route['duration'] as num) < (bestRoute['duration'] as num)) {
          bestRoute = route;
        }
      }
      final encoded = bestRoute['geometry'] as String?;
      if (encoded == null || encoded.isEmpty) {
        throw Exception('OSRM không trả về dữ liệu đường đi.');
      }

      final points = _decodePolyline(encoded);
      if (!mounted) return;
      setState(() {
        _start = start;
        _end = end;
        _markers = _createMarkers();
        _polylines = <Polyline>{
          Polyline(
            polylineId: const PolylineId('osrm-route'),
            points: points,
            color: Colors.blue,
            width: 5,
          ),
        };
        _distanceKm = (bestRoute['distance'] as num).toDouble() / 1000;
        _durationMinutes = (bestRoute['duration'] as num).toDouble() / 60;
      });
      await _fitRoute(points);
    } catch (e) {
      _message(
        'Không thể tìm đường: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _findingRoute = false);
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    final points = <LatLng>[];
    var index = 0;
    var lat = 0;
    var lng = 0;
    while (index < encoded.length) {
      var shift = 0;
      var result = 0;
      int byte;
      do {
        byte = encoded.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20 && index < encoded.length);
      lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      shift = 0;
      result = 0;
      do {
        byte = encoded.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20 && index < encoded.length);
      lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      points.add(LatLng(lat / 1e5, lng / 1e5));
    }
    return points;
  }

  Future<void> _fitRoute(List<LatLng> points) async {
    if (!_mapController.isCompleted || points.isEmpty) return;
    var minLat = points.first.latitude;
    var maxLat = points.first.latitude;
    var minLng = points.first.longitude;
    var maxLng = points.first.longitude;
    for (final point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }
    // Bounds cần có độ rộng tối thiểu để GoogleMap không báo lỗi khi đi gần.
    if ((maxLat - minLat).abs() < 0.001) {
      minLat -= 0.001;
      maxLat += 0.001;
    }
    if ((maxLng - minLng).abs() < 0.001) {
      minLng -= 0.001;
      maxLng += 0.001;
    }
    try {
      final controller = await _mapController.future;
      await controller.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(minLat, minLng),
            northeast: LatLng(maxLat, maxLng),
          ),
          40,
        ),
      );
    } catch (_) {
      await _moveCamera(_start ?? points.first);
    }
  }

  String _durationText(double? minutes) {
    if (minutes == null) return '--';
    final total = minutes.round();
    if (total < 60) return '$total phút';
    final hours = total ~/ 60;
    final rest = total % 60;
    return rest == 0 ? '$hours giờ' : '$hours giờ $rest phút';
  }

  Future<void> _saveFavorite() async {
    if (_start == null ||
        _end == null ||
        _distanceKm == null ||
        _durationMinutes == null) {
      _message('Hãy tìm tuyến đường trước khi lưu yêu thích.');
      return;
    }
    try {
      final route = _SavedRoute(
        id: 0,
        startAddress: _startController.text.trim(),
        endAddress: _endController.text.trim(),
        startLat: _start!.latitude,
        startLng: _start!.longitude,
        endLat: _end!.latitude,
        endLng: _end!.longitude,
        mode: _travelMode,
        distanceKm: _distanceKm!,
        durationMinutes: _durationMinutes!,
      );
      await _routeDatabase.insert(route);
      _message('Đã lưu tuyến đường vào danh sách yêu thích.');
    } catch (e) {
      _message('Không thể lưu SQLite: $e');
    }
  }

  Future<void> _showFavorites() async {
    var routesFuture = _routeDatabase.getAll();
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.68,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Tuyến đường yêu thích',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Đóng',
                        onPressed: () => Navigator.pop(sheetContext),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: FutureBuilder<List<_SavedRoute>>(
                    future: routesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final routes = snapshot.data ?? <_SavedRoute>[];
                      if (routes.isEmpty) {
                        return const Center(
                          child: Text('Chưa có tuyến đường yêu thích.'),
                        );
                      }
                      return ListView.separated(
                        itemCount: routes.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final route = routes[index];
                          return ListTile(
                            leading: const Icon(Icons.alt_route),
                            title: Text(
                              '${route.startAddress}\n→ ${route.endAddress}',
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '${_modeName(route.mode)} · ${route.distanceKm.toStringAsFixed(2)} km · ${_durationText(route.durationMinutes)}',
                            ),
                            onTap: () {
                              setState(() {
                                _start = LatLng(route.startLat, route.startLng);
                                _end = LatLng(route.endLat, route.endLng);
                                _startController.text = route.startAddress;
                                _endController.text = route.endAddress;
                                _resolvedStartText = route.startAddress;
                                _resolvedEndText = route.endAddress;
                                _travelMode = route.mode;
                                _markers = _createMarkers();
                                _clearRoute();
                              });
                              Navigator.pop(sheetContext);
                              _findRoute();
                            },
                            trailing: IconButton(
                              tooltip: 'Xóa tuyến yêu thích',
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () async {
                                await _routeDatabase.delete(route.id);
                                setSheetState(
                                  () => routesFuture = _routeDatabase.getAll(),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _modeName(String mode) {
    switch (mode) {
      case 'walking':
        return 'Đi bộ';
      case 'motorcycle':
        return 'Xe máy';
      default:
        return 'Ô tô';
    }
  }

  Widget _addressField({
    required TextEditingController controller,
    required String label,
    required bool isStart,
  }) {
    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      onSubmitted: (value) => _searchAddress(isStart ? 'start' : 'end', value),
      onChanged: (value) {
        setState(() {
          if (isStart) {
            _resolvedStartText = null;
            _start = _parseCoordinates(value);
          } else {
            _resolvedEndText = null;
            _end = _parseCoordinates(value);
          }
          _markers = _createMarkers();
          _clearRoute();
        });
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Ví dụ: 227 Nguyễn Văn Cừ, TP.HCM',
        isDense: true,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(
          isStart ? Icons.trip_origin : Icons.location_on_outlined,
        ),
        suffixIcon: IconButton(
          tooltip: 'Tìm và chọn địa chỉ',
          onPressed: _searchingAddress
              ? null
              : () =>
                    _searchAddress(isStart ? 'start' : 'end', controller.text),
          icon: const Icon(Icons.search),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomNavbar(title: 'Huỳnh Đại Lục 1250080109'),
      body: Column(
        children: [
          // Giữ ảnh sinhvien.jpg và text thông tin sinh viên như file mẫu.
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 7, 10, 4),
            child: Row(
              children: [
                // ClipRRect(
                //   borderRadius: BorderRadius.circular(8),
                //   child: Image.asset(
                //     'assets/images/sinhvien.jpg',
                //     width: 52,
                //     height: 52,
                //     fit: BoxFit.cover,
                //     errorBuilder: (context, error, stackTrace) => Container(
                //       width: 52,
                //       height: 52,
                //       color: Colors.grey.shade200,
                //       child: const Icon(Icons.person, size: 30),
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 10),
                // const Expanded(
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(
                //         'Huỳnh Đại Lục - 1250080109',
                //         style: TextStyle(
                //           fontSize: 15,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       SizedBox(height: 3),
                //       Text(
                //         'Tìm đường OSRM · Geocoding · SQLite',
                //         style: TextStyle(fontSize: 12, color: Colors.black54),
                //       ),
                //     ],
                //   ),
                // ),
                Text('Tuyến đường yêu thích'),
                IconButton(
                  tooltip: 'Tuyến đường yêu thích',
                  onPressed: _showFavorites,
                  icon: const Icon(Icons.star_outline),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 4, 10, 5),
            child: Column(
              children: [
                _addressField(
                  controller: _startController,
                  label: 'Điểm xuất phát (địa chỉ hoặc tọa độ)',
                  isStart: true,
                ),
                const SizedBox(height: 6),
                _addressField(
                  controller: _endController,
                  label: 'Điểm đến (địa chỉ hoặc tọa độ)',
                  isStart: false,
                ),
                if (_suggestions.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    height: 105,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListView.separated(
                      itemCount: _suggestions.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final place = _suggestions[index];
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.place, size: 20),
                          title: Text(
                            place.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                          onTap: () => _chooseSuggestion(place),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _travelMode,
                        decoration: const InputDecoration(
                          labelText: 'Phương tiện',
                          border: OutlineInputBorder(),
                          isDense: true,
                          prefixIcon: Icon(Icons.directions),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'car', child: Text('Ô tô')),
                          DropdownMenuItem(
                            value: 'walking',
                            child: Text('Đi bộ'),
                          ),
                          DropdownMenuItem(
                            value: 'motorcycle',
                            child: Text('Xe máy'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() {
                            _travelMode = value;
                            _clearRoute();
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton.filledTonal(
                      tooltip: 'Đặt vị trí hiện tại làm điểm xuất phát',
                      onPressed: _gettingLocation
                          ? null
                          : () => _getCurrentLocation(asDestination: false),
                      icon: _gettingLocation
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.my_location),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Đặt vị trí hiện tại làm điểm đến',
                      onPressed: _gettingLocation
                          ? null
                          : () => _getCurrentLocation(asDestination: true),
                      icon: const Icon(Icons.location_searching),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _findingRoute ? null : _findRoute,
                        icon: _findingRoute
                            ? const SizedBox(
                                width: 17,
                                height: 17,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.alt_route),
                        label: Text(
                          _findingRoute ? 'Đang tìm...' : 'Tìm đường',
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton.filledTonal(
                      tooltip: 'Lưu tuyến đường yêu thích',
                      onPressed: _saveFavorite,
                      icon: const Icon(Icons.star),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Xem tuyến đường đã lưu',
                      onPressed: _showFavorites,
                      icon: const Icon(Icons.bookmarks_outlined),
                    ),
                  ],
                ),
                if (_distanceKm != null && _durationMinutes != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 3, bottom: 2),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 14,
                      children: [
                        Text(
                          'Khoảng cách: ${_distanceKm!.toStringAsFixed(2)} km',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Thời gian: ${_durationText(_durationMinutes)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Chạm bản đồ để chọn điểm đến. Dữ liệu địa chỉ/tuyến đường: OpenStreetMap.',
                    style: TextStyle(fontSize: 10, color: Colors.black54),
                  ),
                ),
                if (_travelMode == 'motorcycle')
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Lưu ý: OSRM công cộng chưa có profile xe máy riêng; tuyến xe máy dùng profile đường bộ ô tô để xấp xỉ.',
                      style: TextStyle(fontSize: 10, color: Colors.deepOrange),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: _initialCamera,
              markers: _markers,
              polylines: _polylines,
              onMapCreated: (controller) {
                if (!_mapController.isCompleted)
                  _mapController.complete(controller);
                if (_currentLocation != null) _moveCamera(_currentLocation!);
              },
              onTap: (point) async {
                setState(() {
                  _end = point;
                  _endController.text = _coordinateText(point);
                  _resolvedEndText = _endController.text;
                  _markers = _createMarkers();
                  _clearRoute();
                  _suggestions = <_PlaceSuggestion>[];
                });
                await _moveCamera(point);
              },
              myLocationEnabled: _hasLocationPermission,
              myLocationButtonEnabled: _hasLocationPermission,
              compassEnabled: true,
              mapToolbarEnabled: true,
            ),
          ),
        ],
      ),
    );
  }
}
