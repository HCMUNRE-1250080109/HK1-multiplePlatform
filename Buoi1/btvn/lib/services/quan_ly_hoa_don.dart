import 'dart:io';

import 'package:btvn/models/hoa_don.dart';
import 'package:btvn/models/hoa_don_ca_nhan.dart';
import 'package:btvn/models/hoa_don_dai_ly.dart';
import 'package:btvn/models/hoa_don_cong_ty.dart';

class QuanLyHoaDon {
  List<HoaDon> dsHoaDon = [];

  // 1. Nhập danh sách các hóa đơn
  void nhapDanhSach() {
    stdout.write('Nhập số lượng hóa đơn cần thêm: ');
    int n = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    for (int i = 0; i < n; i++) {
      print('\n--- Nhập hóa đơn thứ ${i + 1} ---');
      print('Chọn loại khách hàng (1: Cá nhân, 2: Đại lý cấp 1, 3: Công ty): ');
      String chon = stdin.readLineSync() ?? '';

      HoaDon? hd;
      if (chon == '1') {
        hd = HoaDonCaNhan();
      } else if (chon == '2') {
        hd = HoaDonDaiLy();
      } else if (chon == '3') {
        hd = HoaDonCongTy();
      } else {
        print('Chọn không hợp lệ, bỏ qua hóa đơn này.');
        continue;
      }

      hd.nhapThongTin();
      dsHoaDon.add(hd);
    }
  }

  // 2. Xuất danh sách các hóa đơn
  void xuatDanhSach() {
    if (dsHoaDon.isEmpty) {
      print('Danh sách hóa đơn hiện đang rỗng!');
      return;
    }
    print('\n================ DANH SÁCH HÓA ĐƠN ================');
    for (int i = 0; i < dsHoaDon.length; i++) {
      print('\n--- Hóa đơn #${i + 1} ---');
      dsHoaDon[i].xuatThongTin();
    }
  }

  // 3. Tính tổng thành tiền
  double tongThanhTien() {
    return dsHoaDon.fold(0, (sum, hd) => sum + hd.tinhThanhTien());
  }

  // 4. Tính tổng tiền trợ giá
  double tongTroGia() {
    return dsHoaDon.fold(0, (sum, hd) => sum + hd.tinhTroGia());
  }

  // 5. Khách hàng có số lượng mua nhiều nhất
  void xuatKHMuaNhieuNhat() {
    if (dsHoaDon.isEmpty) return;
    int maxSL = dsHoaDon.map((e) => e.soLuong).reduce((a, b) => a > b ? a : b);
    print('\n=== KHÁCH HÀNG MUA NHIỀU NHẤT ($maxSL sản phẩm) ===');
    var dsMax = dsHoaDon.where((e) => e.soLuong == maxSL);
    for (var hd in dsMax) {
      hd.xuatThongTin();
    }
  }

  // 6. Tổng số tiền chiết khấu đối với khách hàng công ty
  double tongChietKhauCongTy() {
    double tong = 0;
    for (var hd in dsHoaDon) {
      if (hd is HoaDonCongTy) {
        tong += hd.tinhChietKhau();
      }
    }
    return tong;
  }

  // 7. Sắp xếp tăng dần theo số lượng, bằng nhau thì giảm dần theo thành tiền
  void sapXepDanhSach() {
    dsHoaDon.sort((a, b) {
      int soSanhSL = a.soLuong.compareTo(b.soLuong);
      if (soSanhSL != 0) {
        return soSanhSL; // Tăng dần theo số lượng
      } else {
        return b.tinhThanhTien().compareTo(
          a.tinhThanhTien(),
        ); // Giảm dần theo thành tiền
      }
    });
    print('\n-> Đã sắp xếp danh sách theo tiêu chí yêu cầu.');
  }

  // 8. Tìm hóa đơn theo mã khách hàng x
  void timKiemTheoMa(String maX) {
    var timKiem = dsHoaDon.where(
      (e) => e.maKH.toUpperCase() == maX.trim().toUpperCase(),
    );
    if (timKiem.isNotEmpty) {
      print('\n=== HÓA ĐƠN CỦA MÃ KHÁCH HÀNG: $maX ===');
      for (var hd in timKiem) {
        hd.xuatThongTin();
      }
    } else {
      print('\n-> Khách hàng lạ');
    }
  }
}
