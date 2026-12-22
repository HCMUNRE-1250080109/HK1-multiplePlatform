import 'dart:io';
import 'package:my_dart_02/mon_hoc.dart';

import '../lib/mon_hoc.dart'; // Đổi 'dart_oop_01' thành tên package của bạn

// Hàm đọc danh sách môn học từ file
Future<List<MonHoc>> docFileMonHoc(String fileName) async {
  List<MonHoc> ds = [];
  try {
    List<String> lines = await File(fileName).readAsLines();
    for (String line in lines) {
      if (line.trim().isEmpty) continue;
      List<String> parts = line.split('#');

      String loai = parts[0].trim();
      String maMH = parts[1].trim();
      String tenMH = parts[2].trim();
      int soTC = int.parse(parts[3].trim());

      if (loai == 'LT' && parts.length == 6) {
        double tl = double.parse(parts[4].trim());
        double ck = double.parse(parts[5].trim());
        ds.add(MonLyThuyet(maMH, tenMH, soTC, tl, ck));
      } else if (loai == 'TH' && parts.length == 7) {
        double kt1 = double.parse(parts[4].trim());
        double kt2 = double.parse(parts[5].trim());
        double kt3 = double.parse(parts[6].trim());
        ds.add(MonThucHanh(maMH, tenMH, soTC, kt1, kt2, kt3));
      } else if (loai == 'DA' && parts.length == 6) {
        double gvhd = double.parse(parts[4].trim());
        double gvpb = double.parse(parts[5].trim());
        ds.add(MonDoAn(maMH, tenMH, soTC, gvhd, gvpb));
      }
    }
  } catch (e) {
    print('Lỗi khi đọc file: $e');
  }
  return ds;
}

// Hàm nhập 1 môn học từ bàn phím
MonHoc? nhapMonHocTuBanPhim() {
  print("\n--- Nhập thông tin môn học mới ---");
  stdout.write("Chọn loại môn học (1: Lý thuyết, 2: Thực hành, 3: Đồ án): ");
  String? chon = stdin.readLineSync();

  stdout.write("Nhập mã môn học: ");
  String ma = stdin.readLineSync() ?? "";
  stdout.write("Nhập tên môn học: ");
  String ten = stdin.readLineSync() ?? "";
  stdout.write("Nhập số tín chỉ: ");
  int tc = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

  if (chon == '1') {
    stdout.write("Nhập điểm tiểu luận: ");
    double tl = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Nhập điểm cuối kỳ: ");
    double ck = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    return MonLyThuyet(ma, ten, tc, tl, ck);
  } else if (chon == '2') {
    stdout.write("Nhập điểm KT1: ");
    double k1 = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Nhập điểm KT2: ");
    double k2 = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Nhập điểm KT3: ");
    double k3 = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    return MonThucHanh(ma, ten, tc, k1, k2, k3);
  } else if (chon == '3') {
    stdout.write("Nhập điểm GVHD: ");
    double hd = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Nhập điểm GVPB: ");
    double pb = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    return MonDoAn(ma, ten, tc, hd, pb);
  }
  return null;
}

// Kiểm tra danh sách có sắp xếp tăng dần theo tên môn học hay không
bool kiemTraSapXepTheoTen(List<MonHoc> ds) {
  for (int i = 0; i < ds.length - 1; i++) {
    if (ds[i].tenMH.compareTo(ds[i + 1].tenMH) > 0) {
      return false;
    }
  }
  return true;
}

void main() async {
  print("MSSV: 1250080112 - Họ tên: Bùi Ngô Quang Lý");
  // 1. Tạo file monhoc.txt và đọc nội dung vào danh sách
  List<MonHoc> dsMonHoc = await docFileMonHoc('lib/monhoc.txt');

  // 2. Cho phép nhập thêm môn học từ bàn phím
  stdout.write("Bạn có muốn nhập thêm môn học từ bàn phím? (y/n): ");
  String? rep = stdin.readLineSync();
  if (rep?.toLowerCase() == 'y') {
    MonHoc? mhMoi = nhapMonHocTuBanPhim();
    if (mhMoi != null) dsMonHoc.add(mhMoi);
  }

  // 3. Xuất danh sách môn học
  print("\n=== DANH SÁCH MÔN HỌC ===");
  for (var mh in dsMonHoc) {
    print(mh);
  }

  // 4. Kiểm tra danh sách có sắp xếp tăng dần theo tên hay không
  bool isSorted = kiemTraSapXepTheoTen(dsMonHoc);
  print(
      "\n-> Danh sách ${isSorted ? "ĐÃ" : "CHƯA"} được sắp xếp tăng dần theo tên môn học.");

  // 5. Sắp xếp danh sách tăng dần theo số tín chỉ
  dsMonHoc.sort((a, b) => a.soTinChi.compareTo(b.soTinChi));
  print("\n=== DANH SÁCH SẮP XẾP TĂNG DẦN THEO SỐ TÍN CHỈ ===");
  for (var mh in dsMonHoc) {
    print(mh);
  }

  // 6. Cho biết các môn học có số tín chỉ cao nhất
  if (dsMonHoc.isNotEmpty) {
    int maxTC = dsMonHoc.map((e) => e.soTinChi).reduce((a, b) => a > b ? a : b);
    print("\n=== CÁC MÔN HỌC CÓ SỐ TÍN CHỈ CẠO NHẤT ($maxTC TC) ===");
    var dsMaxTC = dsMonHoc.where((e) => e.soTinChi == maxTC);
    for (var mh in dsMaxTC) {
      print(mh);
    }
  }

  // 7. Nhập vào tên môn học bất kỳ, tìm kiếm hoặc thêm mới
  stdout.write("\nNhập tên môn học cần tìm: ");
  String tenTimKiem = stdin.readLineSync() ?? "";
  var timThay = dsMonHoc
      .where((e) => e.tenMH.toLowerCase() == tenTimKiem.toLowerCase())
      .toList();

  if (timThay.isNotEmpty) {
    print("-> Tìm thấy thông tin môn học:");
    for (var mh in timThay) {
      print(mh);
    }
  } else {
    print(
        "-> Môn học không có trong danh sách. Tiến hành thêm mới vào cuối danh sách.");
    MonHoc? mhMoi = nhapMonHocTuBanPhim();
    if (mhMoi != null) {
      dsMonHoc.add(mhMoi);
      print("Đã thêm thành công!");
    }
  }

  // 8. Tính số tín chỉ trung bình
  if (dsMonHoc.isNotEmpty) {
    int tongTC = dsMonHoc.fold(0, (sum, e) => sum + e.soTinChi);
    double tcTrungBinh = tongTC / dsMonHoc.length;
    print(
        "\n-> SỐ TÍN CHỈ TRUNG BÌNH CỦA CÁC MÔN HỌC: ${tcTrungBinh.toStringAsFixed(2)}");
  }
}
