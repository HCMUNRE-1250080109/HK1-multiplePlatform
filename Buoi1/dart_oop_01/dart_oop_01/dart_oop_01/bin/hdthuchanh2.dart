import 'package:dart_oop_01/nhan_vien.dart';

void main() {
  print("MSSV: 1250080109 - Họ tên: Huỳnh Đại Lục");
  NhanVien nv = NhanVien.fullPara(
    "NV001",
    "Nguyễn Trần Tuấn",
    2.34,
    "Tổ chức",
    23,
  );
  CanBo cb = CanBo.fullPara(
    'NV002',
    'Trần Văn Bình',
    2.34,
    "Tổ chức",
    26,
    "Trưởng phòng",
    2.0,
  );
  NhanVien nv3 = NhanVien.fullPara("NV003", "Nguyễn Nam", 2.34, "Nhân sự", 27);
  // Tạo danh sách các cán bộ và nhân viên
  List<NhanVien> lstNhanVien = [];
  lstNhanVien.add(nv);
  lstNhanVien.add(cb);
  lstNhanVien.add(nv3);
  print("Danh sách nhân viên và cán bộ: ");
  for (NhanVien x in lstNhanVien) {
    print(x);
  }
  // Danh sách các nhân viên và cán bộ xếp loại A
  List<NhanVien> lstLoaiA = lstNhanVien
      .where((a) => a.xepLoai() == "A")
      .toList();
  print('Danh sách nhân viên và cán bộ xếp loại A:');
  for (NhanVien x in lstLoaiA) {
    print(x);
  }

  // Tính tổng lương
  double tongLuong = lstNhanVien.fold(0, (sum, nv) => sum + nv.tinhLuong());
  print("Tổng lương của nhân viên và cán bộ: $tongLuong");
  // Sắp xếp tăng dần theo lương
  lstNhanVien.sort((x, y) => x.tinhLuong().compareTo(y.tinhLuong()));
  print("Danh sách sau khi sắp xếp tăng dần theo lương là:");
  for (NhanVien x in lstNhanVien) {
    print(x);
  }
}
