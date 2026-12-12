import 'elektronik.dart';

class Smartphone extends Elektronik {
  String? _kapasitasStorage;

  Smartphone({super.id, super.nama, super.harga, String? kapasitasStorage}) {
    _kapasitasStorage = kapasitasStorage;
  }

  String? get getstorage => _kapasitasStorage;
  set setstorage(String? storage) => _kapasitasStorage = storage;
}