import 'dart:io';

import '../lib/bt3_lib.dart';

void main() {
  print("Họ và tên: Huỳnh Đại Lục \n MSSV: 1250080109\n");
  List<int> ds = [];

  stdout.write('Nhap so luong phan tu: ');
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    stdout.write('Nhap phan tu thu ${i + 1}: ');
    int x = int.parse(stdin.readLineSync()!);
    ds.add(x);
  }

  // Cau a
  cauA(ds);

  // Cau b
  print('b. Tong cac phan tu = ${cauB(ds)}');

  // Cau c
  cauC(ds);

  // Cau d
  stdout.write('d. Nhap gia tri can tim: ');
  int giaTri = int.parse(stdin.readLineSync()!);

  cauD(ds, giaTri);
}
