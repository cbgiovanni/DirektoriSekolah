import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';

class Kosong extends StatelessWidget {
  const Kosong({super.key, required this.tersimpan});

  final bool tersimpan;

  @override
  Widget build(BuildContext context) {
    final p = context.read<SekolahProvider>();
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      decoration: BoxDecoration(
        color: Warna.kartu,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Warna.garis),
      ),
      child: Column(
        children: [
          Icon(
            tersimpan ? Icons.bookmark_border : Icons.search_off,
            size: 34,
            color: Warna.redup,
          ),
          const SizedBox(height: 12),
          Text(
            tersimpan
                ? 'Belum ada sekolah tersimpan'
                : 'Sekolah tidak ditemukan',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            tersimpan
                ? 'Ketuk ikon simpan di kartu sekolah agar mudah dibuka lagi.'
                : 'Coba kata lain, atau lihat semua jenjang.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.4,
              color: Warna.redup,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: p.reset,
            style: FilledButton.styleFrom(
              backgroundColor: Warna.tinta,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            ),
            child: const Text('Lihat semua sekolah'),
          ),
        ],
      ),
    );
  }
}
