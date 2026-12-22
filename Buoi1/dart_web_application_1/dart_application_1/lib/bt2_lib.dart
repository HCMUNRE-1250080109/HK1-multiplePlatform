import 'dart:io';

int cauA(int soLuong) {
  return soLuong.abs().toString().length;
}

int cauB(int tongSo) {
  int tong = 0;
  int so = tongSo.abs();

  while (so > 0) {
    tong += so % 10;
    so ~/= 10;
  }

  return tong;
}

bool cauC(int so) {
  so = so.abs();

  while (so > 0) {
    int chuSo = so % 10;

    if (chuSo % 2 != 0) {
      return true;
    }

    so ~/= 10;
  }

  return false;
}

int cauD(int so) {
  so = so.abs();

  int lonNhat = 0;

  while (so > 0) {
    int chuSo = so % 10;

    if (chuSo > lonNhat) {
      lonNhat = chuSo;
    }

    so ~/= 10;
  }

  return lonNhat;
}

bool laSoNguyenTo(int n) {
  if (n < 2) {
    return false;
  }

  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

bool cauE(int so) {
  so = so.abs();

  while (so > 0) {
    int chuSo = so % 10;

    if (laSoNguyenTo(chuSo)) {
      return true;
    }

    so ~/= 10;
  }

  return false;
}
