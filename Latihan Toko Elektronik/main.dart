import 'dart:io';

import 'elektronik.dart';
import 'laptop.dart';
import 'smartphone.dart';

void main () {
  var jalan = true;
  var nomorid = 1;
  List <Elektronik> katalog = [];

  void tampilMenu() {
    print("================================");
    print("-----Toko Elektronik Berkah-----");
    print("================================");
    print("1. Tambah Elektronik ");
    print("2. Lihat Produk Elektronik");
    print("3. Hapus Produk Elektronik");
    print("4. Keluar Aplikasi");
    print("================================");
  }

  void tambahElektronik() {
    stdout.write("Pilih Jenis produk (1. Laptop / 2. Smartphone) : ");
    var jenisproduk = int.parse(stdin.readLineSync()!);

    if (jenisproduk == 1) {
      stdout.write("Masukan Nama Produk Laptop : ");
      var inputnama = stdin.readLineSync()!;
      
      stdout.write("Masukan Harga Produk Laptop : ");
      var inputharga = double.parse(stdin.readLineSync()!);

      stdout.write("Masukan Ram Produk Laptop : ");
      var inputram = int.parse(stdin.readLineSync()!);

      stdout.write("Apakah ada garansi resmi? (ya/tidak) : ");
      var verifgaransi = stdin.readLineSync()!;

      var inputthngaransi = 0;
      if (verifgaransi == "ya") {
        stdout.write("Berapa tahun garansi? (tanpa mengetik tahun) : ");
        inputthngaransi = int.parse(stdin.readLineSync()!);
      }

      var produkbaru = Laptop(
        id:nomorid,
        nama: inputnama,
        harga: inputharga,
        ramGb: inputram,
      );
      
      if (inputthngaransi > 0) {
        produkbaru.setgaransi = produkbaru.hitungGaransi(inputthngaransi);
      }
      katalog.add(produkbaru);
    }

    else if (jenisproduk == 2) {
      stdout.write("Masukan Nama Produk Smartphone : ");
      var inputnama = stdin.readLineSync()!;
      
      stdout.write("Masukan Harga Produk Smartphone : ");
      var inputharga = double.parse(stdin.readLineSync()!);

      stdout.write("Masukan kapasitas storage Produk Laptop : ");
      var inputstorage = stdin.readLineSync()!;

      var produkbaru = Smartphone(
        id: nomorid,
        nama: inputnama,
        harga: inputharga,
        kapasitasStorage: inputstorage
      );
      katalog.add(produkbaru);
    }
    nomorid++;
    print("Produk Telah ditambahkan!");
  }

  void lihatElektronik() {
    print("====================");
    print("----Lihat Produk----");
    print("====================");

    var nomor = 1;

    if (katalog.isEmpty == true) {
      print("Belum ada produk yang ditambahkan");
    } else {
      for (var element in katalog) {
        if (element is Laptop) {
          print("${nomor}. | id: ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getram}GB | ${(element.getgaransi ?? 0) > 0 ? "Garansi ${element.getgaransi} tahun" : "Tidak ada garansi"} ");
        }
        else if (element is Smartphone) {
          print("${nomor}. | id: ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getstorage}GB ");
        }
        nomor++;
      }
    }
  }

  void hapusElektronik() {
    if (katalog.isEmpty) {
      print("Katalog Produk Belum Ada!");
    return;
  }

    lihatElektronik();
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
    var inputmenu = int.parse(stdin.readLineSync()!);
    switch (inputmenu) {
      case 1:
        tambahElektronik();
      break;
      case 2:
        lihatElektronik();
        break;
      case 3:
        hapusElektronik();
      case 4:
        keluarAplikasi();
      break;
      default:
    }
  }
}
