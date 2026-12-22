import 'dart:io';

import '../lib/bt2_lib.dart';

void main() {
  print("Họ và tên: Huỳnh Đại Lục \n MSSV: 1250080109\n");
  int so;

  do {
    stdout.write('Nhap so nguyen duong > 10: ');
    so = int.parse(stdin.readLineSync()!);
  } while (so <= 10);

  // Cau a
  print('a. So $so co ${cauA(so)} chu so.');

  // Cau b
  print('b. Tong cac chu so = ${cauB(so)}');

  // Cau c
  if (cauC(so)) {
    print('c. So $so co chua chu so le.');
  } else {
    print('c. So $so khong chua chu so le.');
  }

  // Cau d
  print('d. Chu so lon nhat = ${cauD(so)}');

  // Cau e
  if (cauE(so)) {
    print('e. So $so co chua chu so nguyen to.');
  } else {
    print('e. So $so khong chua chu so nguyen to.');
  }
}
