import 'package:flutter/material.dart';

class ViewBt3 extends StatelessWidget {
  const ViewBt3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Nền xám nhạt
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFE6E6), // Nền hồng nhạt
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black87),
        title: const Text(
          'Quà của Vinh (7)',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.headset_mic_outlined, color: Colors.black54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.cancel_outlined, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Thanh Filter/Sort
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: _buildFilterBar(),
          ),

          // Thanh trạng thái Xu & Bỏ túi quà
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: _buildStatusBanner(),
          ),

          // Danh sách các Voucher
          Expanded(child: _buildVoucherList()),
        ],
      ),
    );
  }

  // Widget Thanh bộ lọc
  Widget _buildFilterBar() {
    final filters = ['Sắp xếp =', 'Dịch vụ v', 'Gần tôi', 'Yêu thích'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Icon phễu lọc
          Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.filter_alt_outlined,
              size: 18,
              color: Colors.black54,
            ),
          ),
          // Các nút lọc
          ...filters.map(
            (filter) => Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                filter,
                style: const TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget hiển thị số Xu và Quà
  Widget _buildStatusBanner() {
    return Row(
      children: [
        // Cột báo Xu
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0), // Nền cam nhạt
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.monetization_on,
                  color: Colors.orange,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Đang có',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                      Text(
                        '1.955 Xu',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.orange, size: 20),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        // Cột thẻ quà
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.blue.shade600, // Nền xanh dương
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.card_giftcard,
                  color: Colors.redAccent,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Bỏ túi ngay',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                      Text(
                        '4 thẻ quà',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Danh sách thẻ Voucher
  Widget _buildVoucherList() {
    // Dữ liệu mô phỏng theo ảnh
    final vouchers = [
      {
        'brand': 'CGV',
        'icon': Icons.movie,
        'title': 'CGV -',
        'desc': 'Đồng giá 79K khi mua vé CGV 2D trên M...',
        'date': 'HSD: 28/02/2025',
        'isFav': false,
        'action': 'Dùng ngay',
        'isExpiringSoon': false,
        'tag': null,
      },
      {
        'brand': 'Mua Sim\nchính chủ',
        'icon': Icons.sim_card,
        'title': 'Giảm 100K',
        'desc': 'Cho đơn từ 0đ',
        'date': 'HSD: 28/02/2025',
        'isFav': true,
        'action': 'Dùng ngay',
        'isExpiringSoon': false,
        'tag': null,
      },
      {
        'brand': 'Ngân hàng\nQuốc Tế VIB',
        'icon': Icons.account_balance,
        'title': 'Tặng 100k',
        'desc': 'Khi mở thẻ VIB Online Plus 2in1 (*)',
        'date': 'HSD: 31/03/2025',
        'isFav': false,
        'action': 'Dùng ngay',
        'isExpiringSoon': false,
        'tag': 'Quà hiện vật',
      },
      {
        'brand': 'Thanh toán\nBảo hiểm',
        'icon': Icons.umbrella,
        'title': 'Hoàn 15K',
        'desc': 'Cho hóa đơn từ 3.000.000đ',
        'date': 'Hết hạn sau 5 ngày',
        'isFav': false,
        'action': 'Dùng ngay',
        'isExpiringSoon': true, // Chữ đỏ cảnh báo
        'tag': null,
      },
      {
        'brand': 'Phí không\ndừng',
        'icon': Icons.directions_car,
        'title': 'Giảm 10K',
        'desc': 'Cho đơn từ 100K',
        'date': '',
        'isFav': false,
        'action': 'Thu thập',
        'isExpiringSoon': false,
        'tag': 'KM đa tầng',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: vouchers.length,
      itemBuilder: (context, index) {
        final item = vouchers[index];
        return _buildVoucherCard(item);
      },
    );
  }

  // Widget cho một thẻ Voucher riêng lẻ
  Widget _buildVoucherCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cột trái: Logo và Tên thương hiệu
          Container(
            width: 90,
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                if (item['tag'] == 'KM đa tầng') ...[
                  const Text(
                    'KM đa tầng',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item['brand'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Đường gạch đứt phân cách (Mô phỏng bằng Container xám mỏng)
          Container(
            width: 1,
            height: 100,
            color: Colors.grey.shade300,
            margin: const EdgeInsets.only(top: 10, bottom: 10),
          ),

          // Cột phải: Thông tin voucher
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dòng đầu: Tiêu đề và Nút tim
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item['title'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Icon(
                        item['isFav'] == true
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: item['isFav'] == true
                            ? Colors.pink
                            : Colors.grey.shade400,
                        size: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Mô tả điều kiện
                  Text(
                    item['desc'] as String,
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  // Dòng hạn sử dụng và Nút hành động
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if ((item['date'] as String).isNotEmpty)
                              Text(
                                item['date'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: item['isExpiringSoon'] == true
                                      ? Colors.red
                                      : Colors.grey.shade600,
                                ),
                              ),
                            if (item['tag'] == 'Quà hiện vật') ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'Quà hiện vật',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Nút hành động (Dùng ngay / Thu thập)
                      item['action'] == 'Thu thập'
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.pink),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                item['action'] as String,
                                style: const TextStyle(
                                  color: Colors.pink,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )
                          : Text(
                              item['action'] as String,
                              style: const TextStyle(
                                color: Colors.pink,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ],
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
