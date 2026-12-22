class SanPham {
  String _maSP = '';
  String _tenSP = '';
  double _donGia = 0;
  double _giamGia = 0;

  // Phương thức khởi tạo mặc định
  SanPham() {
    _maSP = "SP000";
    _tenSP = "Unknow";
    _donGia = 0;
    _giamGia = 0;
  }

  // Phương thức khởi tạo đầy đủ tham số
  SanPham.fullPara(String masp, String tensp, double gia, double giam) {
    _maSP = masp;
    _tenSP = tensp;
    _donGia = gia;
    _giamGia = giam;
  }

  // Getter và Setter cho maSP
  String get maSP => _maSP;
  set maSP(String value) {
    if (value.isNotEmpty) {
      _maSP = value;
    }
  }

  // Getter và Setter cho tenSP
  String get tenSP => _tenSP;
  set tenSP(String value) {
    if (value.isNotEmpty) {
      _tenSP = value;
    }
  }

  // Getter và Setter cho donGia
  double get donGia => _donGia;
  set donGia(double value) {
    if (value > 0) {
      _donGia = value;
    }
  }

  // Getter và Setter cho giamGia
  double get giamGia => _giamGia;
  set giamGia(double value) {
    if (value >= 0) {
      _giamGia = value;
    }
  }

  // Phương thức tính thuế nhập khẩu (10% giá sản phẩm)
  double tinhThueNhapKhau() {
    return 0.1 * _donGia;
  }

  // Phương thức xuất thông tin ra màn hình
  void showInfo() {
    print(
      "Mã sản phẩm: $_maSP, tên: $_tenSP, giá bán: $_donGia, giảm giá: $_giamGia, thuế: ${tinhThueNhapKhau()}",
    );
  }

  void main() {
    SanPham sp = SanPham.fullPara("SP001", "Laptop", 15000000, 500000);
    sp.showInfo();
  }
}
