// Lớp cơ sở PhongThue
class PhongThue {
  String _maPhong = '';
  int _soNguoi = 0;
  double _soDien = 0.0;
  double _soNuoc = 0.0;

  PhongThue(this._maPhong, this._soNguoi, this._soDien, this._soNuoc);

  // Getters
  String get maPhong => _maPhong;
  int get soNguoi => _soNguoi;
  double get soDien => _soDien;
  double get soNuoc => _soNuoc;

  // Phương thức tính tiền phòng (sẽ được ghi đè ở các lớp con)
  double tinhTienPhong() {
    return 0.0;
  }

  @override
  String toString() {
    return "Mã phòng: $_maPhong, Số người: $_soNguoi, Số điện: $_soDien kWh, Số nước: $_soNuoc m3, Tiền phòng: ${tinhTienPhong()}k";
  }
}

// Lớp Phòng loại A
class PhongLoaiA extends PhongThue {
  int _soNguoiThan = 0;

  PhongLoaiA(
    String maPhong,
    int soNguoi,
    double soDien,
    double soNuoc,
    this._soNguoiThan,
  ) : super(maPhong, soNguoi, soDien, soNuoc);

  int get soNguoiThan => _soNguoiThan;

  @override
  double tinhTienPhong() {
    // Tiền phòng = 1400 + 2*Số điện + 8*Số nước + 50*SoNguoithan
    return 1400 + 2 * soDien + 8 * soNuoc + 50 * _soNguoiThan;
  }

  @override
  String toString() {
    return "[Loại A] ${super.toString()}, Người thân ở lại: $_soNguoiThan";
  }
}

// Lớp Phòng loại B
class PhongLoaiB extends PhongThue {
  double _giatUi = 0.0;
  int _soMay = 0;

  PhongLoaiB(
    String maPhong,
    int soNguoi,
    double soDien,
    double soNuoc,
    this._giatUi,
    this._soMay,
  ) : super(maPhong, soNguoi, soDien, soNuoc);

  double get giatUi => _giatUi;
  int get soMay => _soMay;

  @override
  double tinhTienPhong() {
    // Tiền phòng = 2000 + 2*Số điện + 8*Số nước + Giatui*5 + Somay*100
    return 2000 + 2 * soDien + 8 * soNuoc + _giatUi * 5 + _soMay * 100;
  }

  @override
  String toString() {
    return "[Loại B] ${super.toString()}, Giặt ủi: ${_giatUi}kg, Số máy: $_soMay";
  }
}
