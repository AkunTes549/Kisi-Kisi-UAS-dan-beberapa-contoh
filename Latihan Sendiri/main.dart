import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  var jalan = true;
  var nomorid = 1;
  List<Produk> katalog = [];

  void tampilMenu() {
    print("===============================");
    print("----Supermarket Apa Ada Nya----");
    print("===============================");
    print("1. Tambah Produk");
    print("2. Lihat Produk");
    print("3. Hapus Produk");
    print("4. Keluar Aplikasi");
  }

  void tambahProduk() {
    print("-- Tambah Produk --");
    print("===================");
    print("--Produk Tersedia--");
    print("===================");
    print("1. Susu Steril");
    print("2. Susu UHT");
    stdout.write("Pilih Produk (1/2/3) : ");
    var inputtambah = int.parse(stdin.readLineSync()!);
    if (inputtambah == 1) {
      stdout.write("Masukan Nama Produk Susu Steril : ");
      var inputnama = stdin.readLineSync()!;

      stdout.write("Masukan Harga Produk Susu Steril : ");
      var inputhargaproduk = double.parse(stdin.readLineSync()!);

      stdout.write("Kemasan Menggunakan apa? (1. Kaca / 2. Kaleng) : ");
      var inputkemasan = int.parse(stdin.readLineSync()!);
      
      var kemasan;
      if (inputkemasan == 1) {
        kemasan = "Kaca";
      } 
      else if (inputkemasan == 2 ) {
        kemasan = "Kaleng";
      }
      else {
        kemasan = "";
      }


      stdout.write("Apakah ada diskon? (ya/tidak) : ");
      var verifikasidiskon = stdin.readLineSync()!;

      var inputdiskon = 0;
      if (verifikasidiskon == "ya") {
        stdout.write("Berapa Persen Diskon (tanpa %) : ");
        inputdiskon = int.parse(stdin.readLineSync()!);
      }

      var produkbaru = Produksususteril(
        id: nomorid,
        nama: inputnama,
        harga: inputhargaproduk,
        kemasan: kemasan
      );

      if (inputdiskon > 0) {
        produkbaru.sethargadiskon = produkbaru.hargaDiskon(
          inputdiskon, 
          produkbaru.getharga
        );
      }
      katalog.add(produkbaru);
    }

    else if (inputtambah == 2) {
      stdout.write("Masukan Nama Produk Susu UHT : ");
      var inputnama = stdin.readLineSync()!;

      stdout.write("Masukan Harga Produk Susu UHT : ");
      var inputhargaproduk = double.parse(stdin.readLineSync()!);

      stdout.write("Rasa Susu Produk UHT : ");
      var inputrasa = stdin.readLineSync()!;

      var produkbaru = Produksusuuht(
        id: nomorid,
        nama: inputnama,
        harga: inputhargaproduk,
        rasa: inputrasa
      );
      katalog.add(produkbaru);
    }
    nomorid++;
    print("Produk Telah Ditambahkan!!");

  }

  void lihatProduk() {
    print("-- Lihat Produk --");
    print("==============================");

    var nomor = 1;
  
    if (katalog.isEmpty == true) {
      print(" Katalog Produk Belum Ada!");
    } else if (katalog.isNotEmpty == true) {
      for (var element in katalog) {
        if (element is Produksususteril) {
          print("${nomor}. id: ${element.getid} | ${element.getnama} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : "Tidak ada diskon"}");
        } 
        else if (element is Produksusuuht) {
          print("${nomor}. id: ${element.getid} | ${element.getnama} | ${element.getrasa} | ${element.getharga}");
        }
        nomor++;
      }
    }
  }

  void hapusProduk() {
    if (katalog.isEmpty) {
      print("Katalog Produk Belum Ada!");
    return;
  }

    lihatProduk();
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
        case 1 :
        tambahProduk();
        break;
        case 2 :
        lihatProduk();
        break;
        case 3 :
        hapusProduk();
        break;
        case 4 :
        keluarAplikasi();
        break;
      default:
    }
  }
}