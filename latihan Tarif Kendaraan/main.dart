import 'dart:io';

import 'kendaraan.dart';
import 'mobil.dart';
import 'motor.dart';

void main() {
  var jalan = true;
  var nomorid = 1;
  List <Kendaraan> katalog = [];

  void tampilMenu() {
    print("===========================");
    print("---Rental Kendaraan Maju---");
    print("===========================");
    print("1. Tambah Kendaraan");
    print("2. Lihat Kendaraan");
    print("3. Hapus Kendaraan");
    print("4. Keluar Aplikasi");
  }

  void tambahKendaraan() {
    print("====================");
    print("--Tambah Kendaraan--");
    print("====================");

    stdout.write("Pilih kendaraan (1. Mobil / 2. Motor) : ");
    var pilihkendaraan = int.parse(stdin.readLineSync()!);

    if (pilihkendaraan == 1) {
      stdout.write("Masukan Merk Mobil : ");
      var inputmerk = stdin.readLineSync()!;

      stdout.write("Masukan harga sewa Mobil : ");
      var inputharga = double.parse(stdin.readLineSync()!);

      stdout.write("Masukan kapasitas penumpang Mobil : ");
      var inputkapasitas = int.parse(stdin.readLineSync()!);

      stdout.write("Apakah ada asuransi Mobil? (ya/tidak) : ");
      var verifasuransi = stdin.readLineSync()!;

      var inputharisewa = 0;
      var inputarifasuranasi;
      if(verifasuransi == "ya") {
        stdout.write("Berapa hari sewa : ");
        inputharisewa = int.parse(stdin.readLineSync()!);

        stdout.write("Masukan tarif asuransi perhari : ");
        inputarifasuranasi = double.parse(stdin.readLineSync()!);
      }

      var kendaraanbaru = Mobil(
        id: nomorid,
        merk: inputmerk,
        hargaSewa: inputharga,
        kapasitasPenumpang: inputkapasitas
      );

      if (inputarifasuranasi > 0 ) {
        kendaraanbaru.setasuransi = kendaraanbaru.hitungAsuransi(
          inputharisewa, 
          inputarifasuranasi
        );
      }
      katalog.add(kendaraanbaru);
    }

    else if (pilihkendaraan == 2) {
      stdout.write("Masukan Merk Motor : ");
      var inputmerk = stdin.readLineSync()!;

      stdout.write("Masukan harga sewa Motor : ");
      var inputharga = double.parse(stdin.readLineSync()!);

      stdout.write("Masukan jenis Motor? (1. Matic / 2. Manual) : ");
      var inputjenismotor = int.parse(stdin.readLineSync()!);

      var jenismotor = "";
      if (inputjenismotor == 1) {
        jenismotor = "Matic";
      }
      else if (inputjenismotor == 2) {
        jenismotor = "Manual";
      }
      else {
        jenismotor = "";
      }
      var kendaraanbaru = Motor(
        id: nomorid,
        merk: inputmerk,
        hargaSewa: inputharga,
        tipeTransmisi: jenismotor
      );
      katalog.add(kendaraanbaru);
    }
    nomorid++;
    print("Produk telah ditambahkan");
  }

  void lihatKendaraan() {
    print("-- Lihat Kendaraan --");
    print("==============================");

    var nomor = 1;
  
    if (katalog.isEmpty == true) {
      print(" Katalog Kendaraan Belum Ada!");
    } else if (katalog.isNotEmpty == true) {
      for (var element in katalog) {
        if (element is Mobil) {
          print("${nomor}. | ${element.getid} | ${element.getmerk} | ${element.getharga} | ${element.getkapasitas} | ${(element.getasuransi ?? 0) > 0 ? "${element.getasuransi}" : "Tidak ada Asuransi" }");
        } 
        else if (element is Motor) {
          print("${nomor}. | ${element.getid} | ${element.getmerk} | ${element.getharga} | ${element.gettransmisi}");
        }
        nomor++;
      }
    }
  }

  void hapusKendaraan() {
    if (katalog.isEmpty) {
      print("Katalog Produk Belum Ada!");
    return;
  }

    lihatKendaraan();
    stdout.write("Masukkan ID produk yang mau dihapus : ");
    var targetId = int.parse(stdin.readLineSync()!);

    var jumlahSebelum = katalog.length;
    katalog.removeWhere((item) => item.getid == targetId);

    if (katalog.length < jumlahSebelum) {
      print("Produk berhasil dihapus!");
    }       
    else {
      print("ID produk tidak ditemukan.");
    }
  }

  void keluarAplikasi() {
    exit(0);
  }

  while (jalan == true) {
    tampilMenu();
    stdout.write("Pilih Menu (1/2/3/4) : ");
    var pilihmenu = int.parse(stdin.readLineSync()!);

    switch (pilihmenu) {
      case 1:
        tambahKendaraan();
        break;
      case 2:
        lihatKendaraan();
        break;
      case 3: 
        hapusKendaraan();
        break;
      case 4:
        keluarAplikasi();
        break;
      default:
    }
  } 
}