import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../data/sekolah.dart';

// Kotak akreditasi sekolah: huruf A/B/C besar dengan warna sesuai akreditasinya.
class KotakSekolah extends StatelessWidget {
  const KotakSekolah({
    super.key,
    required this.sekolah,
    this.lebar = 84,
    this.tinggi = 104,
  });

  final Sekolah sekolah;
  final double lebar;
  final double tinggi;

  @override
  Widget build(BuildContext context) {
    final skala = lebar / 84;
    return Container(
      width: lebar,
      height: tinggi,
      decoration: BoxDecoration(
        color: Warna.akreditasi(sekolah.akreditasi),
        borderRadius: BorderRadius.circular(18 * skala),
      ),
      padding: EdgeInsets.symmetric(horizontal: 6 * skala),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Akreditasi',
            style: TextStyle(
              fontSize: 11 * skala,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: const Color(0xFF55584D),
            ),
          ),
          SizedBox(height: 2 * skala),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              sekolah.akreditasi ?? '–',
              style: TextStyle(
                fontSize: 38 * skala,
                height: 1.1,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
                color: Warna.tinta,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
