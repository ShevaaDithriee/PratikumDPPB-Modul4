import 'dart:io';
import 'dart:math';

class Pohon {
  int tinggi;
  Pohon(this.tinggi);

  int potongan(int batas) => max(0, tinggi - batas);
}

class Kebun {
  List<Pohon> daftarPohon = [];

  void tambahPohon(Pohon p) => daftarPohon.add(p);

  int totalKayu(int batas) {
    int total = 0;
    for (var p in daftarPohon) {
      total += p.potongan(batas);
    }
    return total;
  }

  int cariBatasMaksimum(int kebutuhan) {
    int kiri = 0;
    int kanan = daftarPohon.map((p) => p.tinggi).reduce(max);
    int hasil = -1;

    while (kiri <= kanan) {
      int tengah = (kiri + kanan) ~/ 2;
      int kayu = totalKayu(tengah);

      if (kayu >= kebutuhan) {
        hasil = tengah;
        kiri = tengah + 1;
      } else {
        kanan = tengah - 1;
      }
    }

    return hasil;
  }
}

void main() {
  var input1 = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  int N = input1[0];
  int M = input1[1];

  var tinggiPohon = stdin.readLineSync()!.split(' ').map(int.parse).toList();
  var kebun = Kebun();

  for (var t in tinggiPohon) {
    kebun.tambahPohon(Pohon(t));
  }

  print(kebun.cariBatasMaksimum(M));
}
