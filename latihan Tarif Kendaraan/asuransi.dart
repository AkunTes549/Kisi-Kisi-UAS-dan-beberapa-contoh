mixin Asuransi {
  double? _biayaAsuransi = 0;

  double hitungAsuransi(int hari, double tarifHarian) {
    return hari * tarifHarian;
  }

  double? get getasuransi => _biayaAsuransi;
  set setasuransi(double? biaya) => _biayaAsuransi = biaya;
}