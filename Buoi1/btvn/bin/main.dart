import 'dart:io';

import 'package:btvn/models/hoa_don_ca_nhan.dart';
import 'package:btvn/models/hoa_don_dai_ly.dart';
import 'package:btvn/models/hoa_don_cong_ty.dart';
import 'package:btvn/services/quan_ly_hoa_don.dart';

void main() {
  print('Huỳnh Đại Lục 1250080109');
  QuanLyHoaDon ql = QuanLyHoaDon();

  // Dữ liệu mẫu ban đầu để kiểm thử
  ql.dsHoaDon.addAll([
    HoaDonCaNhan.fullPara('KH0001', 'Nguyễn Văn A', 4, 5000000, 8),
    HoaDonDaiLy.fullPara('KH0002', 'Đại lý Điện Máy Xanh', 10, 4800000, 7),
    HoaDonCongTy.fullPara('KH0003', 'Công ty FPT', 10, 5000000, 2000),
  ]);

  while (true) {
    print('\n================ MENU QUẢN LÝ HÓA ĐƠN ABC ================');
    print('1. Nhập danh sách hóa đơn mới');
    print('2. Xuất danh sách tất cả hóa đơn');
    print('3. Tính tổng thành tiền tất cả hóa đơn');
    print('4. Tính tổng tiền trợ giá công ty đã hỗ trợ');
    print('5. Cho biết thông tin khách hàng mua nhiều nhất');
    print('6. Tính tổng chiết khấu cho khách hàng CÔNG TY');
    print('7. Sắp xếp danh sách (Tăng theo SL, giảm theo Thành tiền)');
    print('8. Tìm hóa đơn theo Mã Khách Hàng');
    print('0. Thoát chương trình');
    stdout.write('Vui lòng chọn chức năng (0-8): ');

    String chon = stdin.readLineSync() ?? '';
    switch (chon) {
      case '1':
        ql.nhapDanhSach();
        break;
      case '2':
        ql.xuatDanhSach();
        break;
      case '3':
        print(
          '\n-> Tổng thành tiền tất cả hóa đơn: ${ql.tongThanhTien().toStringAsFixed(0)} VNĐ',
        );
        break;
      case '4':
        print(
          '\n-> Tổng tiền trợ giá công ty đã hỗ trợ: ${ql.tongTroGia().toStringAsFixed(0)} VNĐ',
        );
        break;
      case '5':
        ql.xuatKHMuaNhieuNhat();
        break;
      case '6':
        print(
          '\n-> Tổng chiết khấu cho khách hàng Công ty: ${ql.tongChietKhauCongTy().toStringAsFixed(0)} VNĐ',
        );
        break;
      case '7':
        ql.sapXepDanhSach();
        ql.xuatDanhSach();
        break;
      case '8':
        stdout.write('Nhập mã khách hàng cần tìm (ví dụ KH0001): ');
        String maX = stdin.readLineSync() ?? '';
        ql.timKiemTheoMa(maX);
        break;
      case '0':
        print('Cảm ơn bạn đã sử dụng chương trình!');
        return;
      default:
        print('Lựa chọn không hợp lệ. Vui lòng thử lại!');
    }
  }
}
