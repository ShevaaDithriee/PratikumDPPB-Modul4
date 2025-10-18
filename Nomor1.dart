class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!");
  }
}

class Pesawat extends Kendaraan {
  @override
  void jalan() {
    print("Pesawat sedang bergerak di landasan pacu");
  }

  void terbang() {
    print("Pesawat lepas landas dan terbang di udara!");
  }
}

void main() {
  print("=== KODE A: Pewarisan Langsung ===");

  var k = Kendaraan();
  k.jalan();

  var m = Mobil();
  m.jalan();
  m.klakson();

  print("\n=== KODE B: Overriding ===");
  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  print("\n=== PESAWAT ===");
  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}
