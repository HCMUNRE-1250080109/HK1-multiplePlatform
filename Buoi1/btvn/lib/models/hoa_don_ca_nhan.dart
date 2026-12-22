import 'dart:io';

import 'hoa_don.dart';

class HoaDonCaNhan extends HoaDon {
  double khoangCach = 0.0;

  HoaDonCaNhan() : super();

  HoaDonCaNhan.fullPara(
    String maKH,
    String tenKH,
    int soLuong,
    double giaBan,
    this.khoangCach,
  ) : super.fullPara(maKH, tenKH, soLuong, giaBan);

  @override
  double tinhChietKhau() {
    double ck = 0.0;
    if (soLuong >= 3) {
      ck += soLuong * giaBan * 0.05;
    }
    if (khoangCach < 10) {
      ck += soLuong * 50000;
    }
    return ck;
  }

  @override
  double tinhTroGia() {
    double troGia = soLuong * giaBan * 0.02;
    if (soLuong > 2) {
      troGia += 100000;
    }
    return troGia;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    stdout.write('   Khoảng cách giao hàng (km): ');
    khoangCach = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;
  }

  @override
  void xuatThongTin() {
    print('[Khách Hàng Cá Nhân - Khoảng cách: ${khoangCach}km]');
    super.xuatThongTin();
  }
}
