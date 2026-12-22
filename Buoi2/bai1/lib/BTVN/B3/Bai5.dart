import 'package:flutter/material.dart';

void main() {
  runApp(const Bai5App());
}

class Bai5App extends StatelessWidget {
  const Bai5App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập 05 - Giới thiệu Ngành học',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MajorInfoScreen(),
    );
  }
}

class MajorInfoScreen extends StatelessWidget {
  const MajorInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Colors.blue[900],
          title: const Text(
            'Khoa CNTT - ĐH Tài nguyên & Môi trường TP.HCM \n (Huỳnh Đại Lục - 1250080109)',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Colors.amber,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            tabs: [
              Tab(icon: Icon(Icons.computer), text: 'Ngành CNTT'),
              Tab(icon: Icon(Icons.dns), text: 'Ngành HTTT'),
            ],
          ),
        ),
        body: Column(
          children: [
            // Banner biểu trưng Khoa CNTT
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 16.0,
              ),
              width: double.infinity,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/sinhvien.jpg',
                    height: 150,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.school, size: 100, color: Colors.blue),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'KHOA CÔNG NGHỆ THÔNG TIN',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // TabBarView hiển thị thông tin từng ngành
            Expanded(
              child: TabBarView(
                children: [
                  _buildMajorDetail(
                    code: '7480201',
                    name: 'Công nghệ Thông tin (CNTT)',
                    description: 'Ngành Công nghệ Thông tin đào tạo nguồn nhân lực chất lượng cao về phát triển phần mềm, ứng dụng di động, trí tuệ nhân tạo (AI), điện toán đám mây và an toàn thông tin.',
                    career: '• Lập trình viên Web / Mobile / Software\n• Kỹ sư kiểm thử phần mềm (QA/QC)\n• Chuyên viên quản trị mạng & an ninh mạng\n• Kiến trúc sư giải pháp CNTT',
                  ),
                  _buildMajorDetail(
                    code: '7480104',
                    name: 'Hệ thống Thông tin (HTTT)',
                    description: 'Ngành Hệ thống Thông tin kết hợp giữa CNTT và quản lý kinh doanh. Đào tạo chuyên sâu về phân tích dữ liệu, thiết kế và quản trị cơ sở dữ liệu, hoạch định hệ thống ERP cho doanh nghiệp.',
                    career: '• Chuyên viên phân tích nghiệp vụ (Business Analyst - BA)\n• Chuyên viên phân tích & quản trị dữ liệu (Data Analyst)\n• Quản trị viên cơ sở dữ liệu (DBA)\n• Chuyên viên tư vấn giải pháp ERP',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMajorDetail({
    required String code,
    required String name,
    required String description,
    required String career,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Mã ngành: $code',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const Divider(height: 24, thickness: 1),
              const Text(
                'Mô tả ngành học:',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Cơ hội nghề nghiệp:',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Text(
                  career,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
