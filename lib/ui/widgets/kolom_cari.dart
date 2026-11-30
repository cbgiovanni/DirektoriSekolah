import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';

class KolomCari extends StatefulWidget {
  const KolomCari({super.key});

  @override
  State<KolomCari> createState() => _KolomCariState();
}

class _KolomCariState extends State<KolomCari> {
  final _teks = TextEditingController();

  @override
  void dispose() {
    _teks.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    // Ikut kosong saat filter direset dari tombol lain.
    if (p.cari.isEmpty && _teks.text.isNotEmpty) _teks.clear();

    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Warna.kartu,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Warna.garis),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, size: 21, color: Warna.redup),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _teks,
              onChanged: p.ubahCari,
              textInputAction: TextInputAction.search,
              style: const TextStyle(fontSize: 15),
              decoration: const InputDecoration(
                hintText: 'Nama sekolah atau kecamatan',
                hintStyle: TextStyle(color: Warna.redup, fontSize: 15),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          if (p.cari.isNotEmpty)
            IconButton(
              tooltip: 'Hapus pencarian',
              onPressed: () => p.ubahCari(''),
              icon: const Icon(Icons.close, size: 19, color: Warna.redup),
            )
          else
            const SizedBox(width: 12),
        ],
      ),
    );
  }
}
