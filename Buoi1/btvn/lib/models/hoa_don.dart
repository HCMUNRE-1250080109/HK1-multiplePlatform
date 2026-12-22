import 'dart:io';

abstract class HoaDon {
  String _maKH = 'KH0001';
  String _tenKH = 'Chưa nhập tên';
  int _soLuong = 1;
  double _giaBan = 100000.0;

  // Getters & Setters với Kiểm tra hợp lệ (Validation)
  String get maKH => _maKH;
  set maKH(String value) {
    RegExp regex = RegExp(r'^KH\d{4}$');
    if (!regex.hasMatch(value)) {
      throw FormatException(
        'Lỗi: Mã KH phải đúng định dạng KHxxxx (Ví dụ: KH0002)!',
      );
    }
    _maKH = value;
  }

  String get tenKH => _tenKH;
  set tenKH(String value) {
    if (value.trim().isEmpty) {
      throw ArgumentError('Lỗi: Tên khách hàng không được để trống!');
    }
    _tenKH = value.trim();
  }

  int get soLuong => _soLuong;
  set soLuong(int value) {
    if (value <= 0) {
      throw ArgumentError('Lỗi: Số lượng phải lớn hơn 0!');
    }
    _soLuong = value;
  }

  double get giaBan => _giaBan;
  set giaBan(double value) {
    if (value <= 0) {
      throw ArgumentError('Lỗi: Giá bán phải lớn hơn 0!');
    }
    _giaBan = value;
  }

  // 1. Phương thức khởi tạo mặc định
  HoaDon();

  // 2. Phương thức khởi tạo đầy đủ tham số
  HoaDon.fullPara(String maKH, String tenKH, int soLuong, double giaBan) {
    this.maKH = maKH;
    this.tenKH = tenKH;
    this.soLuong = soLuong;
    this.giaBan = giaBan;
  }

  // Các phương thức tính toán
  double tinhThueVAT() => soLuong * giaBan * 0.10;
  double tinhChietKhau();
  double tinhTroGia() => 0.0; // Mặc định đại lý không có trợ giá

  double tinhThanhTien() {
    return (soLuong * giaBan) - tinhChietKhau() + tinhThueVAT() - tinhTroGia();
  }

  // 3. Phương thức nhập thông tin
  void nhapThongTin() {
    while (true) {
      try {
        stdout.write('   Mã khách hàng (KHxxxx): ');
        maKH = stdin.readLineSync() ?? '';
        break;
      } catch (e) {
        print('   ${e.toString().replaceAll('FormatException: ', '')}');
      }
    }

    while (true) {
      try {
        stdout.write('   Tên khách hàng: ');
        tenKH = stdin.readLineSync() ?? '';
        break;
      } catch (e) {
        print('   ${e.toString().replaceAll('ArgumentError: ', '')}');
      }
    }

    while (true) {
      try {
        stdout.write('   Số lượng (>0): ');
        soLuong = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        break;
      } catch (e) {
        print('   ${e.toString().replaceAll('ArgumentError: ', '')}');
      }
    }

    while (true) {
      try {
        stdout.write('   Giá bán (>0): ');
        giaBan = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
        break;
      } catch (e) {
        print('   ${e.toString().replaceAll('ArgumentError: ', '')}');
      }
    }
  }

  // 4. Phương thức xuất thông tin
  void xuatThongTin() {
    print(
      '   Mã KH: $maKH | Tên KH: $tenKH | SL: $soLuong | Đơn giá: ${giaBan.toStringAsFixed(0)}',
    );
    print(
      '   -> Chiết khấu: ${tinhChietKhau().toStringAsFixed(0)} VNĐ | VAT: ${tinhThueVAT().toStringAsFixed(0)} VNĐ',
    );
    print(
      '   -> Trợ giá: ${tinhTroGia().toStringAsFixed(0)} VNĐ | Thành tiền: ${tinhThanhTien().toStringAsFixed(0)} VNĐ',
    );
  }
}
