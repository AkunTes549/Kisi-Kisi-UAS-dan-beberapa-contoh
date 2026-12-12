import 'kendaraan.dart';

class Motor extends Kendaraan {
  String? _tipeTransmisi;

  Motor({super.id, super.merk, super.hargaSewa, String? tipeTransmisi}) {
    _tipeTransmisi = tipeTransmisi;
  }

  String? get gettransmisi => _tipeTransmisi;
  set settransmisi(String? transmisi) => _tipeTransmisi = transmisi;
}