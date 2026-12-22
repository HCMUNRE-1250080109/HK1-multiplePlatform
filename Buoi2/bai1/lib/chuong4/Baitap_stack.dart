import 'package:flutter/material.dart';

class BaiTapStack extends StatelessWidget {
  const BaiTapStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Huỳnh Đại Lục - 1250080109"),
        backgroundColor: Colors.orange,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () {}),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              image: const DecorationImage(
                image: AssetImage('assets/images/dong_phong_nha.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(blurRadius: 10, color: Colors.grey),
                ],
              ),
              child: const Column(
                children: [
                  SizedBox(height: 15),

                  Text(
                    "Động Phong Nha",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      "Động Phong Nha nằm trong Vườn quốc gia Phong Nha - Kẻ Bàng, tỉnh Quảng Bình, là một trong những hang động nổi tiếng và hấp dẫn của Việt Nam.",
                      textAlign: TextAlign.justify,
                      maxLines: 5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
