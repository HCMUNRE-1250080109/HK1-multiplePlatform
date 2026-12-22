import 'package:flutter/material.dart';

class UserStatusDemo extends StatelessWidget {
  const UserStatusDemo({super.key});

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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage('assets/images/sinhvien.jpg'),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Huỳnh Đại Lục",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "ĐANG HỌC TẬP",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const ListTile(
                      leading: Icon(Icons.access_time, color: Colors.blue),
                      title: Text("08:00 - 11:30"),
                      subtitle: Text("Học Flutter"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.restaurant, color: Colors.orange),
                      title: Text("11:30 - 13:00"),
                      subtitle: Text("Nghỉ trưa"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.computer, color: Colors.purple),
                      title: Text("13:00 - 17:00"),
                      subtitle: Text("Lập trình dự án"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.home, color: Colors.red),
                      title: Text("Tối"),
                      subtitle: Text("Về nhà nghỉ ngơi"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
      home: UserStatusDemo(),
    );
  }
}
