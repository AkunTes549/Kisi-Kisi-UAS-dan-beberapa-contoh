mixin Garansi {
  int? _garansi = 0;

  int hitungGaransi(int tahun) {
    return tahun;
  }

  int? get getgaransi => _garansi;
  set setgaransi(int? garansi) => _garansi = garansi;
}