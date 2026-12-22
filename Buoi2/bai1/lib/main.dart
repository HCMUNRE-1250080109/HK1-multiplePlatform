import 'package:flutter/material.dart';

void main() {
  runApp(const Bai1App());
}

class Bai1App extends StatelessWidget {
  const Bai1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentTeacherTabScreen(),
    );
  }
}

class StudentTeacherTabScreen extends StatelessWidget {
  const StudentTeacherTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        bottomNavigationBar: Container(
          color: Colors.blue,
          child: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.person), text: 'Sinh viên'),
              Tab(icon: Icon(Icons.school), text: 'Giảng viên'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [StudentInfoView(), TeacherInfoView()],
        ),
      ),
    );
  }
}

// Giao diện Sinh viên
class StudentInfoView extends StatelessWidget {
  const StudentInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin sinh viên'),
        leading: const Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/sinhvien.jpg',
                height: 150,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.school, size: 100, color: Colors.blue),
              ),
              const SizedBox(height: 20),
              const Text(
                'Họ và tên: Huỳnh Đại Lục',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'MSSV: 1250080109',
                style: TextStyle(color: Colors.red, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              const Text('Lớp: 12_CNPM2', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              const Text('Khóa: 12 Đại học', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              const Text(
                'Ngành: Công nghệ thông tin',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 6),
              const Text(
                'Trường: ĐH Tài nguyên và Môi trường TP.HCM',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Giao diện Giảng viên
class TeacherInfoView extends StatelessWidget {
  const TeacherInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin giảng viên'),
        leading: const Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://cdn-icons-png.flaticon.com/512/1995/1995515.png',
                height: 150,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, size: 100, color: Colors.blue),
              ),
              const SizedBox(height: 20),
              const Text(
                'Giảng viên: Trần Thị A',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Khoa: Công nghệ Thông tin',
                style: TextStyle(color: Colors.red, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              const Text('Học hàm: Thạc sĩ', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              const Text(
                'Chuyên ngành: CNPM',
                style: TextStyle(color: Colors.green, fontSize: 16),
              ),
              const SizedBox(height: 6),
              const Text(
                'Giảng dạy: Nhập môn lập trình,\nLập trình Windows, Lập trình Web',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
