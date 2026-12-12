import 'elektronik.dart';
import 'garansi.dart';

class Laptop extends Elektronik with Garansi {
  int? _ramGb;

  Laptop({super.id, super.nama, super.harga, int? ramGb}) {
    _ramGb = ramGb;
  }

  int? get getram => _ramGb;
  set setram(int? ram) => _ramGb = ram;
}