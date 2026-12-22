import 'package:bthd3/contact_reader_app.dart';
import 'package:flutter/material.dart';
import 'package:another_telephony/telephony.dart';
import 'package:permission_handler/permission_handler.dart';

import 'sms_reader_app.dart';

// Đã xóa 1 dòng import 'contact_reader_app.dart' bị trùng lặp

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Main App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainHomePage(),
    );
  }
}

class MainHomePage extends StatelessWidget {
  const MainHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main App')),
      // Thêm alignment để các nội dung căn giữa màn hình
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Căn giữa theo chiều dọc
          crossAxisAlignment:
              CrossAxisAlignment.center, // Căn giữa theo chiều ngang
          children: [
            const Text(
              'Welcome to the Main App!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30), // Tạo khoảng cách
            // --- PHẦN THÊM ẢNH VÀ TEXT ---
            Image.asset(
              'assets/images/sinhvien.jpg',
              width: 150, // Bạn có thể tùy chỉnh kích thước ảnh ở đây
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Hiển thị icon phụ nếu không tìm thấy đường dẫn ảnh
                return const Icon(Icons.person, size: 100, color: Colors.grey);
              },
            ),
            const SizedBox(height: 10),
            const Text(
              'Huỳnh Đại Lục 1250080109',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            // --- KẾT THÚC PHẦN THÊM ---

            const SizedBox(height: 40), // Tạo khoảng cách với các nút bên dưới
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SmsReaderApp()),
                );
              },
              child: const Text(
                'Go to SMS Reader App',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactsReaderApp(),
                  ),
                );
              },
              child: const Text(
                'Go to contacts Reader App',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
