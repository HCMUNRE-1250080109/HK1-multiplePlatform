import 'package:flutter/material.dart';

class CustomNavbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomNavbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue, // Đổi màu nền tùy thích
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start, // Căn trái
        children: [
          // 1. Logo
          Image.asset(
            'assets/images/sinhvien.jpg', // Đường dẫn logo của bạn
            height: 36,
            width: 36,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 12), // Khoảng cách giữa Logo và Tên
          // 2. Tên App hoặc Tên Màn hình
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  // Bắt buộc phải có dòng này để Flutter biết chiều cao của AppBar
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
