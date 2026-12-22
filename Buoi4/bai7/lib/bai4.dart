import 'dart:async';
import 'dart:convert';

import 'package:bai7/navbar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class RouteFinderScreen extends StatefulWidget {
  const RouteFinderScreen({super.key});

  @override
  State<RouteFinderScreen> createState() => _RouteFinderScreenState();
}

class _PlaceSuggestion {
  const _PlaceSuggestion({required this.name, required this.position});

  final String name;
  final LatLng position;
}

class _RouteFinderScreenState extends State<RouteFinderScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  Set<Marker> _markers = <Marker>{};
  Set<Polyline> _polylines = <Polyline>{};
  List<_PlaceSuggestion> _suggestions = <_PlaceSuggestion>[];

  LatLng? _startLatLng;
  LatLng? _endLatLng;
  LatLng? _currentLatLng;

  double? _distanceKm;
  double? _durationMinutes;
  bool _hasLocationPermission = false;
  bool _isGettingLocation = false;
  bool _isFindingRoute = false;
  bool _isSearching = false;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(10.7769, 106.7009), // TP. Hồ Chí Minh
    zoom: 12,
  );

  @override
  void initState() {
    super.initState();
    // Tự lấy vị trí hiện tại làm điểm xuất phát khi mở màn hình.
    _getCurrentLocation(asDestination: false, showMessage: false);
  }

  @override
  void dispose() {
    _startController.dispose();
    _endController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String _formatCoordinate(LatLng point) =>
      '${point.latitude.toStringAsFixed(6)}, ${point.longitude.toStringAsFixed(6)}';

  LatLng? _parseCoordinates(String value) {
    final parts = value.split(',');
    if (parts.length != 2) return null;

    final latitude = double.tryParse(parts[0].trim());
    final longitude = double.tryParse(parts[1].trim());
    if (latitude == null || longitude == null) return null;
    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      return null;
    }
    return LatLng(latitude, longitude);
  }

  Set<Marker> _buildMarkers() {
    final markers = <Marker>{};

    if (_startLatLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('start'),
          position: _startLatLng!,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: const InfoWindow(title: 'Điểm xuất phát'),
        ),
      );
    }

    if (_endLatLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: _endLatLng!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Điểm đến'),
        ),
      );
    }

    return markers;
  }

  Future<void> _moveCamera(LatLng position) async {
    if (!_controller.isCompleted) return;
    try {
      final controller = await _controller.future;
      await controller.animateCamera(CameraUpdate.newLatLngZoom(position, 14));
    } catch (_) {
      // Bỏ qua nếu bản đồ chưa sẵn sàng hoặc camera không di chuyển được.
    }
  }

  Future<void> _getCurrentLocation({
    bool asDestination = false,
    bool showMessage = true,
  }) async {
    if (mounted) setState(() => _isGettingLocation = true);

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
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
          'Quyền vị trí bị từ chối vĩnh viễn. Hãy bật quyền trong Cài đặt.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final point = LatLng(position.latitude, position.longitude);

      if (!mounted) return;
      setState(() {
        _currentLatLng = point;
        _hasLocationPermission = true;

        if (asDestination) {
          _endLatLng = point;
          _endController.text = _formatCoordinate(point);
        } else {
          _startLatLng = point;
          _startController.text = _formatCoordinate(point);
        }

        _markers = _buildMarkers();
        _polylines.clear();
        _distanceKm = null;
        _durationMinutes = null;
      });

      await _moveCamera(point);
      if (showMessage) {
        _showMessage(
          asDestination
              ? 'Đã đặt vị trí hiện tại làm điểm đến.'
              : 'Đã đặt vị trí hiện tại làm điểm xuất phát.',
        );
      }
    } catch (e) {
      if (showMessage) {
        _showMessage(e.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  void _selectDestination(LatLng point) {
    setState(() {
      _endLatLng = point;
      _endController.text = _formatCoordinate(point);
      _markers = _buildMarkers();
      _polylines.clear();
      _distanceKm = null;
      _durationMinutes = null;
    });
  }

  Future<void> _findRoute() async {
    final start = _parseCoordinates(_startController.text);
    final end = _parseCoordinates(_endController.text);

    if (start == null || end == null) {
      _showMessage(
        'Vui lòng nhập tọa độ theo dạng: Vĩ độ, Kinh độ (VD: 10.7769, 106.7009). '
        'Bạn cũng có thể chạm bản đồ hoặc chọn một kết quả tìm kiếm để đặt điểm đến.',
      );
      return;
    }

    setState(() {
      _isFindingRoute = true;
      _startLatLng = start;
      _endLatLng = end;
    });

    try {
      // OSRM nhận tọa độ theo thứ tự KINH ĐỘ, VĨ ĐỘ.
      final url = Uri.parse(
        'https://router.project-osrm.org/route/v1/driving/'
        '${start.longitude},${start.latitude};'
        '${end.longitude},${end.latitude}'
        '?overview=full&geometries=polyline&steps=false',
      );

      final response = await http.get(url).timeout(const Duration(seconds: 25));

      if (response.statusCode != 200) {
        throw Exception('OSRM trả về mã lỗi ${response.statusCode}.');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final routes = data['routes'] as List<dynamic>?;
      if (data['code'] != 'Ok' || routes == null || routes.isEmpty) {
        throw Exception(
          'Không tìm thấy đường đi cho hai tọa độ đã chọn. Hãy thử điểm khác.',
        );
      }

      final route = routes.first as Map<String, dynamic>;
      final encodedGeometry = route['geometry'] as String?;
      if (encodedGeometry == null || encodedGeometry.isEmpty) {
        throw Exception('OSRM không trả về hình học tuyến đường.');
      }

      final routePoints = _decodePolyline(encodedGeometry);
      final distanceMeters = (route['distance'] as num).toDouble();
      final durationSeconds = (route['duration'] as num).toDouble();

      if (!mounted) return;
      setState(() {
        _distanceKm = distanceMeters / 1000;
        _durationMinutes = durationSeconds / 60;
        _markers = _buildMarkers();
        _polylines = <Polyline>{
          Polyline(
            polylineId: const PolylineId('osrm-route'),
            points: routePoints,
            color: Colors.blue,
            width: 5,
          ),
        };
      });

      await _fitRoute(routePoints);
    } catch (e) {
      _showMessage(
        'Không thể tìm đường: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _isFindingRoute = false);
    }
  }

  Future<void> _fitRoute(List<LatLng> points) async {
    if (!_controller.isCompleted || points.isEmpty) return;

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

    // Thêm một khoảng đệm để tránh bounds quá hẹp.
    const padding = 0.002;
    try {
      final controller = await _controller.future;
      await controller.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(minLat - padding, minLng - padding),
            northeast: LatLng(maxLat + padding, maxLng + padding),
          ),
          40,
        ),
      );
    } catch (_) {
      await _moveCamera(_startLatLng ?? points.first);
    }
  }

  // Giải mã polyline do OSRM trả về (độ chính xác 1e-5).
  List<LatLng> _decodePolyline(String encoded) {
    final points = <LatLng>[];
    var index = 0;
    var latitude = 0;
    var longitude = 0;

    while (index < encoded.length) {
      var shift = 0;
      var result = 0;
      int byte;
      do {
        byte = encoded.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20 && index < encoded.length);

      latitude += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      shift = 0;
      result = 0;
      do {
        byte = encoded.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20 && index < encoded.length);

      longitude += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      points.add(LatLng(latitude / 1e5, longitude / 1e5));
    }

    return points;
  }

  String _normalizeSearchQuery(String query) {
    final trimmed = query.trim();
    final lower = trimmed.toLowerCase();

    // Chuyển một số từ khóa tiếng Việt sang từ khóa OSM thường nhận diện tốt hơn.
    const translations = <String, String>{
      'quán cà phê': 'cafe',
      'quan ca phe': 'cafe',
      'khách sạn': 'hotel',
      'khach san': 'hotel',
      'bệnh viện': 'hospital',
      'benh vien': 'hospital',
      'trường học': 'school',
      'truong hoc': 'school',
      'quán ăn': 'restaurant',
      'quan an': 'restaurant',
      'nhà hàng': 'restaurant',
      'nha hang': 'restaurant',
    };

    for (final entry in translations.entries) {
      if (lower == entry.key) {
        return '${entry.value} in Ho Chi Minh City';
      }
      if (lower.startsWith('${entry.key} ')) {
        return '${entry.value}${trimmed.substring(entry.key.length)}';
      }
    }
    return trimmed;
  }

  Future<void> _searchPlaces() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      _showMessage('Vui lòng nhập tên địa điểm hoặc loại địa điểm cần tìm.');
      return;
    }

    setState(() {
      _isSearching = true;
      _suggestions = <_PlaceSuggestion>[];
    });

    try {
      // Tìm địa điểm bằng OpenStreetMap Nominatim, không dùng Google Places.
      final uri = Uri.https(
        'nominatim.openstreetmap.org',
        '/search',
        <String, String>{
          'q': _normalizeSearchQuery(query),
          'format': 'jsonv2',
          'limit': '8',
          'countrycodes': 'vn',
          'accept-language': 'vi',
        },
      );

      final response = await http
          .get(
            uri,
            headers: const <String, String>{
              'User-Agent': 'RouteFinderStudentApp/1.0 (Flutter coursework)',
              'Accept-Language': 'vi',
            },
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        throw Exception(
          'Dịch vụ tìm địa điểm trả về mã lỗi ${response.statusCode}.',
        );
      }

      final results = jsonDecode(response.body) as List<dynamic>;
      final places = results.map((item) {
        final result = item as Map<String, dynamic>;
        return _PlaceSuggestion(
          name: result['display_name'] as String? ?? 'Địa điểm không có tên',
          position: LatLng(
            double.parse(result['lat'].toString()),
            double.parse(result['lon'].toString()),
          ),
        );
      }).toList();

      if (!mounted) return;
      setState(() => _suggestions = places);
      if (places.isEmpty) {
        _showMessage('Không tìm thấy địa điểm phù hợp. Thử từ khóa khác.');
      }
    } catch (e) {
      _showMessage(
        'Lỗi tìm địa điểm: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  void _chooseSuggestion(_PlaceSuggestion place) {
    _selectDestination(place.position);
    setState(() {
      _suggestions = <_PlaceSuggestion>[];
      _endController.text = _formatCoordinate(place.position);
    });
    _moveCamera(place.position);
    _showMessage('Đã chọn: ${place.name}');
  }

  String _formatDuration(double? minutes) {
    if (minutes == null) return '--';
    final totalMinutes = minutes.round();
    if (totalMinutes < 60) return '$totalMinutes phút';
    final hours = totalMinutes ~/ 60;
    final remainingMinutes = totalMinutes % 60;
    return remainingMinutes == 0
        ? '$hours giờ'
        : '$hours giờ $remainingMinutes phút';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomNavbar(title: 'Huỳnh Đại Lục 1250080109'),
      body: Column(
        children: [
          // Giữ ảnh sinhvien.jpg và thông tin sinh viên của bài mẫu.
          // Padding(
          //   padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
          //   child: Row(
          //     children: [
          //       ClipRRect(
          //         borderRadius: BorderRadius.circular(8),
          //         child: Image.asset(
          //           'assets/images/sinhvien.jpg',
          //           width: 52,
          //           height: 52,
          //           fit: BoxFit.cover,
          //           errorBuilder: (context, error, stackTrace) => Container(
          //             width: 52,
          //             height: 52,
          //             color: Colors.grey.shade200,
          //             child: const Icon(Icons.person, size: 30),
          //           ),
          //         ),
          //       ),
          //       const SizedBox(width: 10),
          //       const Expanded(
          //         child: Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           children: [
          //             Text(
          //               'Huỳnh Đại Lục - 1250080109',
          //               style: TextStyle(
          //                 fontSize: 15,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //             ),
          //             SizedBox(height: 3),
          //             Text(
          //               'Tìm đường đi với OSRM và OpenStreetMap',
          //               style: TextStyle(fontSize: 12, color: Colors.black54),
          //             ),
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Column(
              children: [
                TextField(
                  controller: _startController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Điểm xuất phát (vĩ độ, kinh độ)',
                    hintText: '10.7769, 106.7009',
                    isDense: true,
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.trip_origin),
                  ),
                ),
                const SizedBox(height: 7),
                TextField(
                  controller: _endController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Điểm đến (vĩ độ, kinh độ)',
                    hintText: 'Chạm bản đồ hoặc tìm địa điểm bên dưới',
                    isDense: true,
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _searchPlaces(),
                        decoration: const InputDecoration(
                          labelText: 'Tìm khách sạn, quán ăn, bệnh viện...',
                          isDense: true,
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    IconButton.filledTonal(
                      tooltip: 'Tìm địa điểm',
                      onPressed: _isSearching ? null : _searchPlaces,
                      icon: _isSearching
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.search),
                    ),
                  ],
                ),
                if (_suggestions.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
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
                const SizedBox(height: 5),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _isGettingLocation
                          ? null
                          : () => _getCurrentLocation(asDestination: false),
                      icon: _isGettingLocation
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.my_location),
                      label: const Text('Vị trí hiện tại làm điểm xuất phát'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _isFindingRoute ? null : _findRoute,
                      icon: _isFindingRoute
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.alt_route),
                      label: const Text('Tìm đường đi'),
                    ),
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Mẹo: chạm vào bản đồ để chọn điểm đến.',
                    style: TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ),
                if (_distanceKm != null && _durationMinutes != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.route, size: 18, color: Colors.blue),
                        const SizedBox(width: 5),
                        Text(
                          'Khoảng cách: ${_distanceKm!.toStringAsFixed(2)} km',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.schedule,
                          size: 18,
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Thời gian: ${_formatDuration(_durationMinutes)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: _initialPosition,
              markers: _markers,
              polylines: _polylines,
              onMapCreated: (GoogleMapController controller) {
                if (!_controller.isCompleted) _controller.complete(controller);
                if (_currentLatLng != null) _moveCamera(_currentLatLng!);
              },
              onTap: _selectDestination,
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
