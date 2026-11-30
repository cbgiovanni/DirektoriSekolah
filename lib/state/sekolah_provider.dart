import 'package:flutter/foundation.dart';

import '../data/sekolah.dart';
import '../data/sekolah_repository.dart';

enum Filter { semua, sd, smp, tersimpan }

enum Status { semua, negeri, swasta }

class SekolahProvider extends ChangeNotifier {
  SekolahProvider(
    this._repo, {
    this.jedaMuat = const Duration(milliseconds: 600),
  }) {
    _muatAwal();
  }

  static const perHalaman = 10;

  final SekolahRepository _repo;

  final Duration jedaMuat;

  List<Sekolah> _semua = [];
  bool _siap = false;
  bool _galat = false;
  String _cari = '';
  Filter _filter = Filter.semua;
  Status _status = Status.semua;
  String? _kecamatan;
  final Set<String> _tersimpan = {};
  int _batas = perHalaman;
  bool _memuat = false;

  bool get siap => _siap;
  bool get galat => _galat;
  String get cari => _cari;
  Filter get filter => _filter;
  Status get status => _status;
  String? get kecamatan => _kecamatan;
  bool get memuat => _memuat;
  int get jumlahTersimpan => _tersimpan.length;
  bool tersimpan(Sekolah s) => _tersimpan.contains(s.npsn);

  Future<void> _muatAwal() async {
    try {
      _semua = await _repo.muat();
    } catch (_) {
      _galat = true;
    }
    _siap = true;
    notifyListeners();
  }

  List<Sekolah> get tanpaStatus {
    final kata = _cari.trim().toLowerCase();
    return _semua.where((s) {
      final cocokFilter = switch (_filter) {
        Filter.semua => true,
        Filter.sd => s.jenjang == Jenjang.sd,
        Filter.smp => s.jenjang == Jenjang.smp,
        Filter.tersimpan => _tersimpan.contains(s.npsn),
      };
      final cocokCari =
          kata.isEmpty ||
          s.nama.toLowerCase().contains(kata) ||
          s.kecamatan.toLowerCase().contains(kata) ||
          s.kelurahan.toLowerCase().contains(kata) ||
          s.npsn.contains(kata);
      final cocokKec = _kecamatan == null || s.kecamatan == _kecamatan;
      return cocokFilter && cocokCari && cocokKec;
    }).toList();
  }

  List<Sekolah> get hasil => tanpaStatus
      .where(
        (s) => switch (_status) {
          Status.semua => true,
          Status.negeri => s.negeri,
          Status.swasta => !s.negeri,
        },
      )
      .toList();

  List<Sekolah> get terlihat => hasil.take(_batas).toList();
  bool get adaLagi => hasil.length > _batas;

  ({String nama, int jumlah})? get kecamatanTerbanyak {
    final hitung = <String, int>{};
    for (final s in hasil) {
      hitung[s.kecamatan] = (hitung[s.kecamatan] ?? 0) + 1;
    }
    if (hitung.isEmpty) return null;
    final teratas = hitung.entries.reduce((a, b) => b.value > a.value ? b : a);
    return (nama: teratas.key, jumlah: teratas.value);
  }

  Future<void> muatLagi() async {
    if (_memuat || !adaLagi) return;
    _memuat = true;
    notifyListeners();
    await Future<void>.delayed(jedaMuat);
    _batas += perHalaman;
    _memuat = false;
    notifyListeners();
  }

  void ubahCari(String nilai) => _ubah(() => _cari = nilai);
  void pilihFilter(Filter f) => _ubah(() => _filter = f);
  void pilihStatus(Status s) => _ubah(() => _status = s);
  void pilihKecamatan(String? k) => _ubah(() => _kecamatan = k);

  void simpan(Sekolah s) {
    if (!_tersimpan.remove(s.npsn)) _tersimpan.add(s.npsn);
    notifyListeners();
  }

  void reset() => _ubah(() {
    _cari = '';
    _filter = Filter.semua;
    _status = Status.semua;
    _kecamatan = null;
  });

  void _ubah(VoidCallback aksi) {
    aksi();
    _batas = perHalaman;
    notifyListeners();
  }
}
