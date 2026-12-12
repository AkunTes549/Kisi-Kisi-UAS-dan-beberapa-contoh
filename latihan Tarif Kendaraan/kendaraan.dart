abstract class Kendaraan {
  int? _id;
  String? _merk;
  double? _hargaSewa;

  Kendaraan({int? id, String? merk, double? hargaSewa}) {
    _id = id;
    _merk = merk;
    _hargaSewa = hargaSewa;
  }

  int? get getid => _id;
  String? get getmerk => _merk;
  double? get getharga => _hargaSewa;

  set setid(int? id) => _id = id;
  set setmerk(String? merk) => _merk = merk;
  set setharga(double? hargaSewa) => _hargaSewa = hargaSewa;
}