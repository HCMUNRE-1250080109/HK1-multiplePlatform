import 'package:flutter/material.dart';

class BottomNavigationDemo extends StatefulWidget {
  const BottomNavigationDemo({super.key});

  @override
  State<BottomNavigationDemo> createState() => _BottomNavigationDemoState();
}

class _BottomNavigationDemoState extends State<BottomNavigationDemo> {
  int currentIndex = 0;

  final List<Widget> pages = [
    buildPage(
      "THƯ VIỆN",
      Icons.library_books,
      Colors.blue,
      "Thư viện hiện đại với hàng nghìn đầu sách phục vụ sinh viên.",
    ),
    buildPage(
      "PHÒNG MÁY",
      Icons.computer,
      Colors.green,
      "Hệ thống phòng máy cấu hình cao phục vụ học tập và nghiên cứu.",
    ),
    buildPage(
      "NHÀ THI ĐẤU",
      Icons.sports_soccer,
      Colors.orange,
      "Khu thể thao đa năng dành cho các hoạt động ngoại khóa.",
    ),
  ];

  static Widget buildPage(
    String title,
    IconData icon,
    Color color,
    String description,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 100, color: color),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Huỳnh Đại Lục - 1250080109"),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        actions: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: AssetImage('assets/images/sinhvien.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: "Thư viện",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.computer),
            label: "Phòng máy",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: "Thể thao",
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomNavigationDemo(),
    );
  }
}
