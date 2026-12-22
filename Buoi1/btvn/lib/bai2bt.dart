import 'dart:io';

import 'package:path/path.dart';

// Hàm kiểm tra chuỗi có đối xứng hay không (bỏ qua khoảng trắng và viết hoa/thường)
bool isPalindrome(String text) {
  String cleanText = text.replaceAll(' ', '').toLowerCase();
  String reversedText = cleanText.split('').reversed.join('');
  return cleanText == reversedText;
}

void bai2() {
  print('=== BÀI TẬP 2: THAO TÁC TRÊN CHUỖI ===');

  // a. Nhập vào 1 chuỗi và xuất chuỗi đó ra màn hình
  stdout.write('Nhập vào một chuỗi: ');
  String input = stdin.readLineSync() ?? '';

  print('\n---------------- KẾT QUẢ ----------------');
  print('a. Chuỗi vừa nhập: "$input"');

  // b. Đếm số ký tự là nguyên âm
  // Nguyên âm tiếng Việt (bao gồm cả các dấu) và tiếng Anh
  RegExp vowelRegex = RegExp(
    r'[aáàảãạâấầẩẫậăắằẳẵặeéèẻẽẹêếềểễệiíìỉĩịoóòỏõọôốồổỗộơớờởỡợuúùủũụưứừửữựyýỳỷỹỵAÁÀẢÃẠÂẤẦẨẪẬĂẮẰẲẴẶEÉÈẺẼẸÊẾỀỂỄỆIÍÌỈĨỊOÓÒỎÕỌÔỐỒỔỖỘƠỚỜỞỠỢUÚÙỦŨỤƯỨỪỬỮỰYÝỲỶỸỴ]',
  );

  int countVowels = vowelRegex.allMatches(input).length;
  print('b. Số ký tự nguyên âm trong chuỗi: $countVowels');

  // c. Đếm số từ trong chuỗi
  List<String> words = input
      .trim()
      .split(RegExp(r'\s+'))
      .where((element) => element.isNotEmpty)
      .toList();
  print('c. Số từ trong chuỗi: ${words.length}');

  // d. Kiểm tra chuỗi đối xứng
  bool doiXung = isPalindrome(input);
  print('d. Chuỗi ${doiXung ? "LÀ" : "KHÔNG PHẢI LÀ"} chuỗi đối xứng.');

  // e. Đảo ngược thứ tự các từ trong chuỗi
  String reversedDigits = input.split('').reversed.join('');
  print('e. Chuỗi sau khi đảo ngược các chữ số: "$reversedDigits"');
}
