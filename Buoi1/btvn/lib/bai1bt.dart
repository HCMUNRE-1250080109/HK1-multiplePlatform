import 'dart:io';
import 'dart:math';

// Hàm kiểm tra danh sách có đối xứng hay không
bool isSymmetric(List<int> list) {
  for (int i = 0; i < list.length ~/ 2; i++) {
    if (list[i] != list[list.length - 1 - i]) {
      return false;
    }
  }
  return true;
}

// Hàm kiểm tra danh sách có sắp xếp tăng dần hay không
bool isSortedAscending(List<int> list) {
  for (int i = 0; i < list.length - 1; i++) {
    if (list[i] > list[i + 1]) {
      return false;
    }
  }
  return true;
}

void bai1() {
  print('=== BÀI TẬP 1: THAO TÁC TRÊN DANH SÁCH NGẪU NHIÊN ===');

  // Nhập số lượng phần tử của danh sách
  stdout.write('Nhập số lượng phần tử của danh sách (n > 0): ');
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n <= 0) {
    print('Số lượng phần tử không hợp lệ!');
    return;
  }

  // Tạo danh sách các số nguyên ngẫu nhiên trong phạm vi từ 5 đến 100
  Random random = Random();
  List<int> list = List.generate(n, (_) => random.nextInt(96) + 5);

  print('\n---------------- KẾT QUẢ ----------------');

  // a. Xuất các phần tử trong danh sách ra màn hình
  print('a. Danh sách ngẫu nhiên được tạo: $list');

  // a (tiếp). Tính tổng các phần tử có trong danh sách
  int tong = list.reduce((sum, element) => sum + element);
  print('a. Tổng các phần tử trong danh sách: $tong');

  // b. Tính trung bình cộng các số lẻ có trong danh sách
  List<int> soLe = list.where((e) => e % 2 != 0).toList();
  if (soLe.isNotEmpty) {
    double tbcLe = soLe.reduce((sum, e) => sum + e) / soLe.length;
    print('b. Trung bình cộng các số lẻ: ${tbcLe.toStringAsFixed(2)}');
  } else {
    print('b. Danh sách không có số lẻ.');
  }

  // c. Cho biết danh sách có là danh sách đối xứng hay không
  bool doiXung = isSymmetric(list);
  print('c. Danh sách ${doiXung ? "LÀ" : "KHÔNG PHẢI LÀ"} danh sách đối xứng.');

  // d. Cho biết danh sách tạo ra có được sắp xếp tăng dần hay không
  bool tangDan = isSortedAscending(list);
  print('d. Danh sách ${tangDan ? "ĐÃ" : "CHƯA"} được sắp xếp tăng dần.');

  // e. Tìm phần tử lớn nhất có trong danh sách
  int maxVal = list.reduce((max, element) => element > max ? element : max);
  print('e. Phần tử lớn nhất trong danh sách: $maxVal');

  // f. Tìm phần tử là số chẵn lớn nhất
  List<int> soChan = list.where((e) => e % 2 == 0).toList();
  if (soChan.isNotEmpty) {
    int maxChan = soChan.reduce(
      (max, element) => element > max ? element : max,
    );
    print('f. Phần tử là số chẵn lớn nhất: $maxChan');
  } else {
    print('f. Danh sách không có số chẵn.');
  }

  // g. Nhập một giá trị, tìm xem có trong danh sách hay không và xóa
  stdout.write('\ng. Nhập một giá trị cần tìm: ');
  int? val = int.tryParse(stdin.readLineSync() ?? '');

  if (val == null) {
    print('Giá trị nhập vào không hợp lệ!');
    return;
  }

  if (list.contains(val)) {
    print('-> Tìm thấy giá trị $val trong danh sách.');
    list.removeWhere((element) => element == val);
    print('   Đã xóa các phần tử có giá trị bằng $val.');
    print('   Danh sách sau khi xóa: $list');
  } else {
    print('-> Không tìm thấy.');
  }
}
