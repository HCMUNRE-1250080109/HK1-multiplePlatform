import 'package:buoi3/chuong3/bt1.dart';
import 'package:buoi3/chuong3/listDetai.dart';
import 'package:buoi3/chuong3/my_dialog.dart';
import 'package:buoi3/chuong3/my_grid_view_01.dart';
import 'package:buoi3/chuong3/my_list_item.dart';
import 'package:buoi3/chuong3/my_list_view.dart';
import 'package:buoi3/chuong3/my_list_view_demo.dart';
import 'package:buoi3/chuong3/vidu3.dart';
import 'package:buoi3/chuong3/view_bt01.dart';
import 'package:buoi3/chuong3/view_bt2.dart';
import 'package:buoi3/chuong3/view_bt3.dart';
import 'package:buoi3/chuong4/huongdan2.dart';
import 'package:buoi3/chuong4/media_picker_home.dart';
import 'package:flutter/material.dart';

void main() {
  // Đảm bảo gọi MyApp() để kích hoạt phần builder bên dưới
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Sử dụng builder để chèn giao diện mặc định lên MỌI màn hình
      builder: (context, child) {
        return Stack(
          children: [
            // 1. child chính là màn hình hiện tại (ví dụ: MyDialog)
            if (child != null) child,

            // 2. Giao diện Logo và Text mặc định (đưa lên GÓC TRÊN BÊN PHẢI)
            Positioned(
              // t
              bottom: 100, // Cách đỉnh màn hình 40px (để tránh thanh trạng thái/tai thỏ)
              left: 16, // Cách bên phải 16px (bạn có thể thay thành left: 16 nếu muốn bên trái)
              child: IgnorePointer(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Hình ảnh logo (Đã FIX dấu xuyệt \ thành /)
                    Image.asset(
                      'assets/images/sinhvien.jpg', // Đảm bảo đã khai báo file .jpg này trong pubspec.yaml
                      width: 35, // Làm nhỏ lại một chút (24x24) cho phù hợp với góc trên
                      height: 35,
                      errorBuilder: (context, error, stackTrace) {
                        // Nếu vẫn lỗi ảnh, hiển thị icon mặc định này để không bị crash ứng dụng
                        return const Icon(
                          Icons.school,
                          size: 24,
                          color: Colors.blue,
                        );
                      },
                    ),
                    const SizedBox(width: 6),
                    // Text mặc định
                    const DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 12, // Nhỏ lại cho vừa vặn góc trên
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        decoration:
                            TextDecoration.none, // Bỏ gạch chân mặc định
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Huỳnh Đại Lục'),
                          Text(
                            '1250080109 ',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },

      home: PhotoCaptureApp(),
    );
  }
}

class MediaPickerApp extends StatelessWidget {
  const MediaPickerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Media Picker App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MediaPickerHome(),
    );
  }
}
