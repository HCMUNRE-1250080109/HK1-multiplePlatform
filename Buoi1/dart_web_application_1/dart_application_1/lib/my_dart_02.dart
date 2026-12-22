import 'dart:io';



void demo02() {
  stdout.write("Nhập một số nguyên: ");
  String? input = stdin.readLineSync();
  if (input != null && input.isNotEmpty) {
    print("Bạn đã nhập: $input");
    int number = int.parse(input);
    if (dart_application_1.checkPrime(number)) {
      print("$number là số nguyên tố.");
    } else {
      print("$number không là số nguyên tố.");
    }
  } else {
    print("Không có dữ liệu nhập vào.");
  }
}
