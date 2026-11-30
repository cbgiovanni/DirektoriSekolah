import 'dart:convert';

import 'package:flutter/services.dart';

import 'sekolah.dart';

class SekolahRepository {
  SekolahRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<Sekolah>> muat() async {
    final teks = await _bundle.loadString('assets/data/sekolah_bandung.json');
    final daftar = jsonDecode(teks) as List<dynamic>;
    return daftar
        .map((e) => Sekolah.dariJson(e as Map<String, dynamic>))
        .toList();
  }
}
