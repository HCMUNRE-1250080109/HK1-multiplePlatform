import 'package:bai7/bai4.dart';
import 'package:bai7/btvn.dart';

import 'package:flutter/material.dart';

import 'maps_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Bản đồ Ứng dụng',
      debugShowCheckedModeBanner: false,
      home: RouteFinderAdvancedScreen(),
    );
  }
}

class MapNavigatorApp extends StatelessWidget {
  const MapNavigatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Map Navigator', home: MapScreen());
  }
}

class RouteFinderApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Route Finder', home: RouteFinderScreen());
  }
}
