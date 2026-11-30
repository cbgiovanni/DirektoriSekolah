import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';

class Kepala extends StatelessWidget {
  const Kepala({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Warna.kartu,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Warna.garis),
          ),
          alignment: Alignment.center,
          child: Image.asset('assets/images/logo.png', width: 30, height: 30),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Direktori Sekolah',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 2),
              Text(
                'Kota Bandung · SD dan SMP',
                style: TextStyle(fontSize: 12.5, color: Warna.redup),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: Warna.kartu,
              shape: const CircleBorder(side: BorderSide(color: Warna.garis)),
              child: IconButton(
                tooltip: 'Sekolah tersimpan',
                onPressed: () => p.pilihFilter(
                  p.filter == Filter.tersimpan
                      ? Filter.semua
                      : Filter.tersimpan,
                ),
                icon: Icon(
                  p.filter == Filter.tersimpan
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  size: 21,
                ),
              ),
            ),
            if (p.jumlahTersimpan > 0)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Warna.tinta,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Warna.latar, width: 2),
                  ),
                  child: Text(
                    '${p.jumlahTersimpan}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
