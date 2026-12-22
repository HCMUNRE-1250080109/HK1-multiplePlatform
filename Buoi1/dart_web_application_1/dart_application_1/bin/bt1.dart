import 'dart:io';

import 'package:dart_application_1/bt1_lib.dart';

void main() {
  print("Họ và tên: Huỳnh Đại Lục \n MSSV: 1250080109\n");
  int? soLuong = nhapSoNguyenDuong("Nhập số lượng que kem cần mua (>0): ");
  if (soLuong == null) return;

  double? giaTien = nhapSoThucDuong("Nhập giá tiền cho 1 que kem: ");
  if (giaTien == null) return;

  double phanTramGiam = tinhPhanTramGiam(soLuong);
  double tienPhaiTra = tinhTienPhaiTra(soLuong, giaTien);

  print("----------------------------------");
  print("Số lượng mua: $soLuong que");
  print("Đơn giá: $giaTien VNĐ");
  print("Mức giảm giá: ${phanTramGiam * 100}%");
  print("Tổng tiền phải trả: ${tienPhaiTra.toStringAsFixed(0)} VNĐ");
}
