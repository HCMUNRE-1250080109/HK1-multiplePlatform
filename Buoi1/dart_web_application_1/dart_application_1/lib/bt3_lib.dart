import 'dart:io';

void cauA(List<int> ds) {
  print('a. Danh sach vua nhap:');
  print(ds);
}

int cauB(List<int> ds) {
  int tong = 0;

  for (int i = 0; i < ds.length; i++) {
    tong += ds[i];
  }

  return tong;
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

void cauC(List<int> ds) {
  print('c. Cac phan tu la so nguyen to:');

  for (int i = 0; i < ds.length; i++) {
    if (laSoNguyenTo(ds[i])) {
      print(ds[i]);
    }
  }
}

void cauD(List<int> ds, int giaTri) {
  int viTri = ds.indexOf(giaTri);

  if (viTri == -1) {
    ds.insert(0, giaTri);
    print('Khong co $giaTri trong danh sach.');
    print('Da them $giaTri vao dau danh sach.');
    print('Danh sach sau khi them: $ds');
  } else {
    print('$giaTri co trong danh sach.');
    print('Vi tri cua $giaTri la: $viTri');
  }
}
