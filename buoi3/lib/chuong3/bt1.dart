import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Assignment01Screen(),
    );
  }
}

class Assignment01Screen extends StatelessWidget {
  const Assignment01Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        leading: const Icon(Icons.home, color: Colors.black),
        title: const Text(
          'ListView Demo',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Column(
        children: [
          // Tiêu đề 1: Chọn loại đề tài
          _buildHeader('Chọn loại đề tài'),

          // Danh sách cuộn ngang
          _buildHorizontalList(),

          // Tiêu đề 2: Chọn chuyên ngành thực hiện
          _buildHeader('Chọn chuyên ngành thực hiện'),

          // Danh sách cuộn dọc
          Expanded(child: _buildVerticalList()),
        ],
      ),
    );
  }

  // Hàm tiện ích tạo thanh tiêu đề màu xanh lam
  Widget _buildHeader(String title) {
    return Container(
      width: double.infinity,
      color: Colors.lightBlue,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Widget xây dựng danh sách ngang (các vòng tròn)
  Widget _buildHorizontalList() {
    final topics = ['Đồ án', 'KLKS', 'Luận văn', 'Khác'];

    return SizedBox(
      height: 110, // Giới hạn chiều cao cho list ngang
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: topics.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
            width: 80,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              shape: BoxShape.circle, // Tạo hình tròn
              border: Border.all(color: Colors.purpleAccent, width: 1),
            ),
            alignment: Alignment.center,
            child: Text(
              topics[index],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }

  // Widget xây dựng danh sách dọc (các thẻ chuyên ngành)
  Widget _buildVerticalList() {
    // Dữ liệu mô phỏng
    final majors = [
      {
        'title': 'Công nghệ phần mềm',
        'desc': 'Phát triển các ứng dụng giải quyết các vấn đề thực tế',
      },
      {
        'title': 'Hệ thống thông tin',
        'desc': 'Phát triển các kỹ thuật xử lý thông tin trong tổ chức',
      },
      {
        'title': 'Mạng máy tính',
        'desc': 'Xử lý các vấn đề liên quan đến mạng máy tính',
      },
      {
        'title': 'An toàn thông tin',
        'desc': 'Thiết kế và đảm bảo an toàn cho hệ thống máy tính',
      },
    ];

    return ListView.builder(
      itemCount: majors.length,
      padding: const EdgeInsets.only(top: 8),
      itemBuilder: (context, index) {
        final major = majors[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFD4CFC7), // Màu xám nhạt theo thiết kế
            borderRadius: BorderRadius.circular(40), // Bo tròn hai đầu
            border: Border.all(color: Colors.black54),
          ),
          child: ListTile(
            leading: const Icon(Icons.home, color: Colors.black87),
            title: Text(
              major['title']!,
              style: const TextStyle(
                color: Colors.red, // Chữ đỏ cho tiêu đề
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              major['desc']!,
              style: const TextStyle(color: Colors.black87, fontSize: 13),
            ),
            trailing: const Icon(
              Icons.arrow_forward,
              color: Colors.black87,
            ), // Icon mũi tên phải
          ),
        );
      },
    );
  }
}
