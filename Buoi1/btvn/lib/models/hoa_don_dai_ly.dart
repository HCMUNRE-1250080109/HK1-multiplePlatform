import 'dart:io';

import 'hoa_don.dart';

class HoaDonDaiLy extends HoaDon {
  int soNamHopTac = 0;

  HoaDonDaiLy() : super();

  HoaDonDaiLy.fullPara(
    String maKH,
    String tenKH,
    int soLuong,
    double giaBan,
    this.soNamHopTac,
  ) : super.fullPara(maKH, tenKH, soLuong, giaBan);

  @override
  double tinhChietKhau() {
    double phanTramCK = 0.30;
    if (soNamHopTac > 5) {
      phanTramCK += (soNamHopTac - 5) * 0.01;
      if (phanTramCK > 0.35) phanTramCK = 0.35;
    }
    return soLuong * giaBan * phanTramCK;
  }

  @override
  void nhapThongTin() {
    super.nhapThongTin();
    stdout.write('   Số năm hợp tác: ');
    soNamHopTac = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  }

  @override
  void xuatThongTin() {
    print('[Đại Lý Cấp 1 - Hợp tác: $soNamHopTac năm]');
    super.xuatThongTin();
  }
}
