class DeTai {
  final String _maDeTai;
  final String _tenDeTai;
  final String _tenGiangVien;
  final String _noiDung;
  final String _chuyenNganh;
  DeTai({
    required String maDeTai,
    required String tenDeTai,
    required String tenGiangVien,
    required String noiDung,
    required String chuyenNganh,
  }) : _chuyenNganh = chuyenNganh,
       _noiDung = noiDung,
       _tenDeTai = tenDeTai,
       _tenGiangVien = tenGiangVien,
       _maDeTai = maDeTai;
  String get getMaDeTai => _maDeTai;
  String get tenDeTai => _tenDeTai;
  String get tenGiangVien => _tenGiangVien;
  String get noiDung => _noiDung;
  String get chuyenNganh => _chuyenNganh;
}
