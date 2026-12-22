import 'package:flutter/material.dart';

class ViewBt2 extends StatelessWidget {
  const ViewBt2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Giả lập thanh trạng thái phía trên nếu cần
        toolbarHeight: 10,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Lưới các dịch vụ chính
            _buildMainServicesGrid(),

            const SizedBox(height: 16),

            // 2. Section: Sự kiện đang diễn ra
            _buildSectionTitle('Sự kiện đang diễn ra'),
            _buildEventBanner(),

            const SizedBox(height: 20),

            // 3. Section: MoMo đề xuất
            _buildSectionTitle('MoMo đề xuất'),
            _buildRecommendedServices(),

            const SizedBox(height: 10),

            // Banner nhỏ phần đề xuất
            _buildSmallBanner(),

            const SizedBox(height: 30), // Khoảng trống cuộn dưới cùng
          ],
        ),
      ),

      // 4. Thanh điều hướng dưới cùng (Bottom Navigation) với nút Scan ở giữa
      floatingActionButton: _buildScanQRButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // --- CÁC WIDGET THÀNH PHẦN ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // Lưới dịch vụ 3x4
  Widget _buildMainServicesGrid() {
    final services = [
      {
        'icon': Icons.swap_horiz,
        'color': Colors.redAccent,
        'label': 'Chuyển tiền',
      },
      {
        'icon': Icons.receipt_long,
        'color': Colors.teal,
        'label': 'Thanh toán\nhóa đơn',
      },
      {
        'icon': Icons.phone_android,
        'color': Colors.blue,
        'label': 'Nạp tiền điện\nthoại',
      },
      {
        'icon': Icons.sim_card,
        'color': Colors.orange,
        'label': 'Mua mã thẻ di\nđộng',
      },

      {
        'icon': Icons.savings,
        'color': Colors.pinkAccent,
        'label': 'Heo Đất MoMo',
      },
      {
        'icon': Icons.directions_walk,
        'color': Colors.green,
        'label': 'Đi bộ cùng\nMoMo',
      },
      {
        'icon': Icons.water_drop,
        'color': Colors.blueAccent,
        'label': 'Thanh toán\nnước',
      },
      {
        'icon': Icons.account_balance_wallet,
        'color': Colors.teal,
        'label': 'Quản lý chi\ntiêu',
      },

      {'icon': Icons.group, 'color': Colors.purpleAccent, 'label': 'Quỹ nhóm'},
      {'icon': Icons.show_chart, 'color': Colors.blue, 'label': 'Chứng Khoán'},
      {'icon': Icons.sms, 'color': Colors.red, 'label': 'Vietlott SMS'},
      {
        'icon': Icons.grid_view,
        'color': Colors.grey,
        'label': 'Xem thêm\ndịch vụ',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Tắt cuộn của GridView để cuộn chung với SingleChildScrollView
      padding: const EdgeInsets.symmetric(horizontal: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.7,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return _buildIconText(
          services[index]['icon'] as IconData,
          services[index]['color'] as Color,
          services[index]['label'] as String,
        );
      },
    );
  }

  // Banner Sự kiện (Mô phỏng bằng gradient màu)
  Widget _buildEventBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9A9E), Color(0xFFFECFEF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: const Center(
        child: Text(
          'Banner Sự kiện \n(Tích lá lộc - Đến 50 triệu)',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.pink,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  // Dịch vụ đề xuất
  Widget _buildRecommendedServices() {
    final recommended = [
      {
        'icon': Icons.monetization_on,
        'color': Colors.orange,
        'label': 'Vay Nhanh',
      },
      {
        'icon': Icons.movie,
        'color': Colors.orangeAccent,
        'label': 'Mua vé xem ...',
      },
      {
        'icon': Icons.card_giftcard,
        'color': Colors.redAccent,
        'label': 'Túi Thần Tài',
      },
      {
        'icon': Icons.credit_card,
        'color': Colors.purpleAccent,
        'label': 'Ví Trả Sau',
      },
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: recommended.map((item) {
        return _buildIconText(
          item['icon'] as IconData,
          item['color'] as Color,
          item['label'] as String,
        );
      }).toList(),
    );
  }

  // Banner nhỏ "Gieo quẻ"
  Widget _buildSmallBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8D6), // Màu nền vàng nhạt
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade200),
      ),
      child: Row(
        children: [
          const Icon(Icons.book, color: Colors.redAccent, size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '2025 nhờ ai mà nở hoa?',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'Gieo quẻ với AI, tìm quý nhân của bạn',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.pink,
              elevation: 0,
              side: const BorderSide(color: Colors.pink, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              minimumSize: const Size(80, 32),
            ),
            child: const Text(
              'Gieo ngay',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget cho các Icon tròn + chữ
  Widget _buildIconText(IconData icon, Color color, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Colors.black87),
        ),
      ],
    );
  }

  // Nút Quét QR nổi ở giữa
  Widget _buildScanQRButton() {
    return Container(
      height: 65,
      width: 65,
      margin: const EdgeInsets.only(top: 30),
      child: FloatingActionButton(
        backgroundColor: Colors.pink,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
        onPressed: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.qr_code_scanner, color: Colors.white, size: 28),
            SizedBox(height: 2),
            Text('Quét QR', style: TextStyle(color: Colors.white, fontSize: 9)),
          ],
        ),
      ),
    );
  }

  // Thanh Bottom Navigation tùy chỉnh
  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6.0,
      color: Colors.white,
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNavItem(Icons.home, 'MoMo', Colors.pink),
            _buildBottomNavItem(Icons.card_giftcard, 'Ưu đãi', Colors.grey),
            const SizedBox(width: 40), // Khoảng trống cho nút nổi
            _buildBottomNavItem(Icons.history, 'Lịch sử GD', Colors.grey),
            _buildBottomNavItem(Icons.person_outline, 'Tôi', Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, Color color) {
    return InkWell(
      onTap: () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
