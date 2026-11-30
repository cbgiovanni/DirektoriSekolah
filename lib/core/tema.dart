import 'package:flutter/material.dart';

class Warna {
  static const latar = Color(0xFFF5F5F0);
  static const kartu = Colors.white;
  static const tinta = Color(0xFF161616);
  static const redup = Color(0xFF7A7B7E);
  static const garis = Color(0xFFE7E7E1);
  static const sage = Color(0xFFE6EDCB);
  static const pasir = Color(0xFFEDEAE1);

  // Latar kotak sekolah menurut akreditasi BAN-PDM.
  static Color akreditasi(String? nilai) => switch (nilai) {
    'A' => sage,
    'B' => const Color(0xFFF3E9C9),
    'C' => const Color(0xFFF4DDD6),
    _ => const Color(0xFFEAEAE6),
  };
}

ThemeData temaAplikasi() {
  final dasar = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: Warna.tinta,
    scaffoldBackgroundColor: Warna.latar,
    fontFamily: 'PlusJakartaSans',
  );
  return dasar.copyWith(
    textTheme: dasar.textTheme.apply(
      bodyColor: Warna.tinta,
      displayColor: Warna.tinta,
    ),
    splashFactory: InkSparkle.splashFactory,
  );
}
