import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: BaiTap06()),
  );
}

class BaiTap06 extends StatelessWidget {
  const BaiTap06({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // Top Navigation Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNeumorphicButton(Icons.arrow_back),
                  const Text(
                    'P L A Y L I S T, Huỳnh Đại Lục 1250080109',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  _buildNeumorphicButton(Icons.menu),
                ],
              ),
              const SizedBox(height: 20),

              // Thẻ hiển thị Ảnh bìa Bài hát & Thông tin
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.white,
                      offset: Offset(-5, -5),
                      blurRadius: 10,
                    ),
                    BoxShadow(
                      color: Colors.grey.shade500,
                      offset: const Offset(5, 5),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: 140,
                      height: 180,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/sinhvien.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                                Icons.school,
                                size: 80,
                                color: Colors.blue,
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Tên bài hát & Ca sĩ
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 4.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Kota The Friend',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Birdie',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 28,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Thời gian & Chế độ phát
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text('0:00', style: TextStyle(color: Colors.black54)),
                  Icon(Icons.shuffle, color: Colors.black54),
                  Icon(Icons.repeat, color: Colors.black54),
                  Text('4:22', style: TextStyle(color: Colors.black54)),
                ],
              ),
              const SizedBox(height: 10),

              // Thanh thời lượng bài hát
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 6,
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 0,
                  ),
                ),
                child: Slider(
                  value: 0.35,
                  onChanged: (val) {},
                  activeColor: Colors.green,
                  inactiveColor: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 15),

              // Nút điều khiển nhạc
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: _buildControlTile(Icons.skip_previous)),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildControlTile(Icons.play_arrow, isMain: true),
                  ),
                  const SizedBox(width: 15),
                  Expanded(child: _buildControlTile(Icons.skip_next)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNeumorphicButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          const BoxShadow(
            color: Colors.white,
            offset: Offset(-3, -3),
            blurRadius: 5,
          ),
          BoxShadow(
            color: Colors.grey.shade500,
            offset: const Offset(3, 3),
            blurRadius: 5,
          ),
        ],
      ),
      child: Icon(icon, color: Colors.black54),
    );
  }

  Widget _buildControlTile(IconData icon, {bool isMain = false}) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          const BoxShadow(
            color: Colors.white,
            offset: Offset(-4, -4),
            blurRadius: 8,
          ),
          BoxShadow(
            color: Colors.grey.shade500,
            offset: const Offset(4, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          icon,
          size: isMain ? 32 : 24,
          color: isMain ? Colors.black87 : Colors.black54,
        ),
      ),
    );
  }
}
