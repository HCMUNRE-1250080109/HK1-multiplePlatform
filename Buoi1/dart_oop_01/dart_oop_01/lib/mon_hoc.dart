// Lớp cơ sở MonHoc
abstract class MonHoc {
  String _maMH = '';
  String _tenMH = '';
  int _soTinChi = 0;

  MonHoc(this._maMH, this._tenMH, this._soTinChi);

  String get maMH => _maMH;
  String get tenMH => _tenMH;
  int get soTinChi => _soTinChi;

  // Phương thức tính điểm trung bình (trừu tượng)
  double tinhDTB();

  // Quy đổi điểm hệ 4 (điểm chữ)
  String quyDoiDiemChu() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 'A';
    if (dtb >= 7.0) return 'B';
    if (dtb >= 5.5) return 'C';
    if (dtb >= 4.0) return 'D';
    return 'F';
  }

  // Quy đổi sang hệ 4 (điểm số)
  double quyDoiHiemHe4() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 4.0;
    if (dtb >= 7.0) return 3.0;
    if (dtb >= 5.5) return 2.0;
    if (dtb >= 4.0) return 1.0;
    return 0.0;
  }

  @override
  String toString() {
    return "Mã MH: $_maMH | Tên MH: $_tenMH | Số TC: $_soTinChi | ĐTB: ${tinhDTB().toStringAsFixed(2)} | Điểm chữ: ${quyDoiDiemChu()} | Hệ 4: ${quyDoiHiemHe4()}";
  }
}

// 1. Môn Lý thuyết
class MonLyThuyet extends MonHoc {
  double _diemTieuLuan = 0.0;
  double _diemCuoiKy = 0.0;

  MonLyThuyet(
    String maMH,
    String tenMH,
    int soTinChi,
    this._diemTieuLuan,
    this._diemCuoiKy,
  ) : super(maMH, tenMH, soTinChi);

  @override
  double tinhDTB() {
    // DTB = Điểm tiểu luận * 0.3 + Điểm cuối kỳ * 0.7
    return _diemTieuLuan * 0.3 + _diemCuoiKy * 0.7;
  }

  @override
  String toString() {
    return "[Lý thuyết] ${super.toString()} (TL: $_diemTieuLuan, CK: $_diemCuoiKy)";
  }
}

// 2. Môn Thực hành
class MonThucHanh extends MonHoc {
  double _diemKT1 = 0.0;
  double _diemKT2 = 0.0;
  double _diemKT3 = 0.0;

  MonThucHanh(
    String maMH,
    String tenMH,
    int soTinChi,
    this._diemKT1,
    this._diemKT2,
    this._diemKT3,
  ) : super(maMH, tenMH, soTinChi);

  @override
  double tinhDTB() {
    // DTB = Trung bình cộng các bài kiểm tra
    return (_diemKT1 + _diemKT2 + _diemKT3) / 3.0;
  }

  @override
  String toString() {
    return "[Thực hành] ${super.toString()} (KT1: $_diemKT1, KT2: $_diemKT2, KT3: $_diemKT3)";
  }
}

// 3. Môn Đồ án
class MonDoAn extends MonHoc {
  double _diemGVHD = 0.0;
  double _diemGVPB = 0.0;

  MonDoAn(
    String maMH,
    String tenMH,
    int soTinChi,
    this._diemGVHD,
    this._diemGVPB,
  ) : super(maMH, tenMH, soTinChi);

  @override
  double tinhDTB() {
    // DTB = (Điểm GVHD + Điểm GVPB) / 2
    return (_diemGVHD + _diemGVPB) / 2.0;
  }

  @override
  String toString() {
    return "[Đồ án] ${super.toString()} (GVHD: $_diemGVHD, GVPB: $_diemGVPB)";
  }
}
