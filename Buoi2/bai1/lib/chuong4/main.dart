import 'package:bai1/chuong4/Baitap_stack.dart';
import 'package:flutter/material.dart';

import 'Layout_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BaiTapStack(),
    );
  }
}
