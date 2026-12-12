import 'asuransi.dart';
import 'kendaraan.dart';

class Mobil extends Kendaraan with Asuransi {
  int? _kapasitasPenumpang;

  Mobil({super.id, super.merk, super.hargaSewa, int? kapasitasPenumpang}) {
    _kapasitasPenumpang = kapasitasPenumpang;
  }

  int? get getkapasitas => _kapasitasPenumpang;
  set setkapasitas(int? kapasitas) => _kapasitasPenumpang = kapasitas;
}