import 'dart:io';

// Hàm tính tỉ lệ giảm giá dựa vào số lượng
double tinhPhanTramGiam(int soLuong) {
  if (soLuong > 10) {
    return 0.10; // Giảm 10%
  } else if (soLuong >= 5) {
    return 0.05; // Giảm 5%
  }
  return 0.0; // Không giảm
}

// Hàm tính tổng tiền phải trả
double tinhTienPhaiTra(int soLuong, double giaTien) {
  double phanTramGiam = tinhPhanTramGiam(soLuong);
  double tongTien = soLuong * giaTien;
  return tongTien * (1 - phanTramGiam);
}

// Hàm nhập số nguyên dương từ bàn phím
int? nhapSoNguyenDuong(String thongBao) {
  stdout.write(thongBao);
  int? value = int.tryParse(stdin.readLineSync() ?? '');
  if (value == null || value <= 0) {
    print("Dữ liệu nhập vào phải là số nguyên > 0!");
    return null;
  }
  return value;
}

// Hàm nhập số thực dương từ bàn phím
double? nhapSoThucDuong(String thongBao) {
  stdout.write(thongBao);
  double? value = double.tryParse(stdin.readLineSync() ?? '');
  if (value == null || value <= 0) {
    print("Giá tiền phải là số thực > 0!");
    return null;
  }
  return value;
}
