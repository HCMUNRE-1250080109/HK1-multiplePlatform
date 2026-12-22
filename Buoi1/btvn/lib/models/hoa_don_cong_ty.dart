import 'dart:io';

import 'hoa_don.dart';

class HoaDonCongTy extends HoaDon {
  int soNhanVien = 0;

  HoaDonCongTy() : super();

  HoaDonCongTy.fullPara(
    String maKH,
    String tenKH,
    int soLuong,
    double giaBan,
    this.soNhanVien,
  ) : super.fullPara(maKH, tenKH, soLuong, giaBan);

  @override
  double tinhChietKhau() {
    double phanTramCK = 0.0;
    if (soNhanVien > 5000) {
      phanTramCK = 0.07;
    } else if (soNhanVien > 1000) {
      phanTramCK = 0.05;
    }
    return soLuong * giaBan * phanTramCK;
  }

  @override
  double tinhTroGia() {
    return soLuong * 120000.0;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    stdout.write('   Số lượng nhân viên: ');
    soNhanVien = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  }

  @override
  void xuatThongTin() {
    print('[Khách Hàng Công Ty - Nhân viên: $soNhanVien]');
    super.xuatThongTin();
  }
}
