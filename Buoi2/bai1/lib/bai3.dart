import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductScreen(),
    );
  }
}

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});

  final List<Map<String, String>> products = [
    {
      "id": "SP001",
      "name": "Laptop Dell Inspiron",
      "manufacturer": "Dell",
      "price": "18.500.000 VNĐ",
      "description": "Laptop học tập - văn phòng, CPU i5, RAM 8GB.",
      "image": "https://picsum.photos/500/250?random=1",
    },
    {
      "id": "SP002",
      "name": "iPhone 17",
      "manufacturer": "Apple",
      "price": "36.990.000 VNĐ",
      "description": "Điện thoại cao cấp, chip A19 Bionic.",
      "image": "https://picsum.photos/500/250?random=2",
    },
    {
      "id": "SP003",
      "name": "Tai nghe Sony WH-1000XM5",
      "manufacturer": "Sony",
      "price": "7.490.000 VNĐ",
      "description": "Tai nghe chống ồn cao cấp, pin lâu.",
      "image": "https://picsum.photos/500/250?random=3",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Huỳnh Đại Lục - 1250080109"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Image.asset(
            'assets/images/sinhvien.jpg', // Đường dẫn logic đã khai báo
            width: 250, // Chiều rộng hình ảnh
            height: 250, // Chiều cao hình ảnh
            fit: BoxFit.contain, // Cách hình ảnh hiển thị vừa vặn trong khung
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.blue,
            child: const Text(
              "Danh sách sản phẩm",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final sp = products[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          sp["image"]!,
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Mã sản phẩm: ${sp["id"]}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text("Tên sản phẩm: ${sp["name"]}"),

                        Text("Nhà sản xuất: ${sp["manufacturer"]}"),

                        Text(
                          "Giá bán: ${sp["price"]}",
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text("Mô tả: ${sp["description"]}"),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
