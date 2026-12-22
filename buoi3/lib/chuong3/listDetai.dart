import 'package:buoi3/chuong3/detai.dart';
import 'package:buoi3/chuong3/detaiItem.dart';
import 'package:flutter/material.dart';

class MyListDeTai extends StatefulWidget {
  const MyListDeTai({super.key});
  @override
  State<MyListDeTai> createState() => _MyListDeTaiState();
}

class _MyListDeTaiState extends State<MyListDeTai> {
  void _showDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  static final List<DeTai> dsDeTai = [
    DeTai(
      maDeTai: "DT01",
      tenDeTai: 'Khai thác tập hữu ích cao trên CSDL giao dịch',
      tenGiangVien: 'ThS. Nguyễn Thanh Truyền',
      noiDung: 'Khai phá tập UNRE, tìm hiểu và vận dụng các kỹ thuật tỉa hiệu quả để giảm bớt không gian tìm kiếm',
      chuyenNganh: 'CNPM',
    ),
    DeTai(
      maDeTai: "DT03",
      tenDeTai:
          'Phát hiện tấn công và ngăn ngừa phát tán mã độc trong hệ thống mạng',
      tenGiangVien: 'ThS. Nguyễn Thanh Truyền',
      noiDung: 'Khai phá topK UNRE, kết hợp với việc tăng ngưỡng sớm để có được minUtil lớn nhất, từ đó áp dụng các chiến lược tỉa và tăng ngưỡng.',

      chuyenNganh: 'CNPM',
    ),
    DeTai(
      maDeTai: "DT02",
      tenDeTai: 'Khai thác K tập hữu ích cao nhất (topKUNRE)',
      tenGiangVien: 'TS. Vũ Đức Thịnh',
      noiDung: 'Khai phá topKUNRE, kết hợp với việc tăng ngưỡng sớm để có được minUtil lớn nhất, từ đó áp dụng các chiến lược tỉa và tăng ngưỡng.',
      chuyenNganh: 'MMT',
    ),
    DeTai(
      maDeTai: "DT04",
      tenDeTai: 'Xây dựng hệ thống thông tin hỗ trợ việc giảng dạy tại UNRET',
      tenGiangVien: 'ThS. Nguyễn Văn Lễ',
      noiDung: 'Khai phá topKUNRE, kết hợp với việc tăng ngưỡng sớm để có được minUtil lớn nhất, từ đó áp dụng các chiến lược tỉa và tăng ngưỡng.',
      chuyenNganh: 'HTTT',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView Demo"),
        backgroundColor: const Color.fromARGB(255, 239, 168, 4),
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () {}),
      ),
      body: ListView.builder(
        itemCount: dsDeTai.length,
        itemBuilder: (BuildContext context, int index) {
          return DeTaiItem(deTai: dsDeTai[index]);
        },
      ),
    );
  }
}
