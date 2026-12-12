import 'dart:io';

abstract class Kamar {
  int _id;
  String _nomorKamar;
  double _tarif;
  Kamar(this._id, this._nomorKamar, this._tarif);
  int get id => _id;
  String get nomorKamar => _nomorKamar;
  double get tarif => _tarif;
}

mixin PajakLayanan {
  double _totalTagihan = 0;
  double hitungPajak(int persen, double tarif) => tarif + (tarif * persen / 100);
  double get totalTagihan => _totalTagihan;
  set totalTagihan(double val) => _totalTagihan = val;
}

class SuiteRoom extends Kamar with PajakLayanan {
  String _view;
  SuiteRoom(int id, String nomor, double tarif, this._view) : super(id, nomor, tarif);
  String get view => _view;
}

class StandardRoom extends Kamar {
  String _tipeKasur;
  StandardRoom(int id, String nomor, double tarif, this._tipeKasur) : super(id, nomor, tarif);
  String get tipeKasur => _tipeKasur;
}

void main() {
  List<Kamar> katalog = [];
  int nomor = 1;
  while (true) {
    print('\n-- Hotel Nusantara --\n(1) Tambah (2) Lihat (3) Hapus');
    stdout.write('Pilih: ');
    switch (stdin.readLineSync()) {
      case '1':
        stdout.write('Jenis (1. Suite / 2. Standard): ');
        var j = stdin.readLineSync();
        stdout.write('Nomor Kamar: '); var noKamar = stdin.readLineSync() ?? '';
        stdout.write('Tarif Malam: '); var tarif = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        if (j == '1') {
          stdout.write('View (1. Pantai / 2. Kota): ');
          var v = stdin.readLineSync();
          String view = v == '1' ? 'Pantai' : (v == '2' ? 'Kota' : '');
          var suite = SuiteRoom(nomor, noKamar, tarif, view);
          stdout.write('Kena pajak layanan? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            stdout.write('Persen pajak: ');
            int p = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
            if (p > 0) suite.totalTagihan = suite.hitungPajak(p, tarif);
          }
          katalog.add(suite);
        } else if (j == '2') {
          stdout.write('Tipe Kasur: '); var kasur = stdin.readLineSync() ?? '';
          katalog.add(StandardRoom(nomor, noKamar, tarif, kasur));
        }
        nomor++;
        print('Kamar berhasil ditambahkan');
        break;
      case '2':
        if (katalog.isEmpty) { print('Daftar kamar kosong'); break; }
        for (int i = 0; i < katalog.length; i++) {
          var item = katalog[i];
          if (item is SuiteRoom) {
            String tgh = item.totalTagihan > 0 ? 'Total: ${item.totalTagihan}' : 'Bebas Pajak';
            print('${i + 1}. id: ${item.id} | ${item.nomorKamar} | ${item.tarif} | ${item.view} | $tgh');
          } else if (item is StandardRoom) {
            print('${i + 1}. id: ${item.id} | ${item.nomorKamar} | ${item.tarif} | ${item.tipeKasur}');
          }
        }
        break;
      case '3':
        if (katalog.isEmpty) { print('Daftar kamar kosong'); break; }
        for (var item in katalog) { print('id: ${item.id} | Kamar ${item.nomorKamar}'); }
        stdout.write('Masukkan ID hapus: ');
        int idHapus = int.tryParse(stdin.readLineSync() ?? '-1') ?? -1;
        int idx = katalog.indexWhere((e) => e.id == idHapus);
        if (idx == -1) { print('Kamar tidak ada dalam list'); }
        else {
          stdout.write('Apakah Anda yakin hapus Kamar ${katalog[idx].nomorKamar}? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            katalog.removeAt(idx);
            print('Kamar berhasil dihapus');
          } else { print('Kamar tidak jadi dihapus'); }
        }
        break;
    }
  }
}