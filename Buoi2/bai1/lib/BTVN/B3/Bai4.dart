import 'package:flutter/material.dart';

void main() {
  runApp(const Bai4App());
}

class Bai4App extends StatelessWidget {
  const Bai4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 04 - Thông tin Nhóm',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GroupInfoScreen(),
    );
  }
}

class GroupInfoScreen extends StatelessWidget {
  const GroupInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu 3 thành viên trong nhóm
    final List<Map<String, String>> members = [
      {'mssv': '1250080109', 'name': 'Huỳnh Đại Lục', 'role': 'Nhóm trưởng'},
      {'mssv': '2001220002', 'name': 'huy huỳnh quốc', 'role': 'Thành viên'},
      {'mssv': '2001220003', 'name': 'Lê Văn C', 'role': 'Thành viên'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Thông tin Nhóm Học Tập'),
        backgroundColor: Colors.blue[800],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Khung chứa Logo và Thông tin chung của Nhóm
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Hình ảnh đại diện nhóm
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/sinhvien.jpg',
                        height: 150,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.school,
                              size: 100,
                              color: Colors.blue,
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'NHÓM LẬP TRÌNH DI ĐỘNG',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Divider(),
                    _buildGroupHeaderRow('Mã nhóm:', 'N01_CNTT'),
                    _buildGroupHeaderRow(
                      'Số lượng thành viên:',
                      '03 sinh viên',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Danh sách thành viên:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            // Danh sách hiển thị thông tin 3 thành viên
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                final isLeader = member['role'] == 'Nhóm trưởng';

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: isLeader ? Colors.blue : Colors.grey.shade300,
                      width: isLeader ? 1.5 : 1,
                    ),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isLeader
                          ? Colors.blue
                          : Colors.blue.shade100,
                      child: Icon(
                        isLeader ? Icons.star : Icons.person,
                        color: isLeader ? Colors.white : Colors.blue[900],
                      ),
                    ),
                    title: Text(
                      member['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('MSSV: ${member['mssv']}'),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isLeader
                            ? Colors.red.shade100
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        member['role']!,
                        style: TextStyle(
                          color: isLeader ? Colors.red[800] : Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupHeaderRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
