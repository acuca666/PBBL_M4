import 'package:flutter/foundation.dart';

class Pendaftar {
  Pendaftar({required this.nama, required this.email, required this.sesi});

  final String nama;
  final String email;
  final String sesi;
}

class PendaftarModel extends ChangeNotifier {
  final List<Pendaftar> daftarPendaftar = [];

  void tambah(Pendaftar pendaftar) {
    daftarPendaftar.add(pendaftar);
    notifyListeners();
  }

  int jumlahSesi(String sesi) {
    return daftarPendaftar.where((pendaftar) => pendaftar.sesi == sesi).length;
  }
}
