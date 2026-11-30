import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';
import 'format.dart';

class Ringkasan extends StatelessWidget {
  const Ringkasan({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    final daftar = p.tanpaStatus;
    final negeri = daftar.where((s) => s.negeri).length;
    return Row(
      children: [
        Expanded(
          child: _Angka(
            nilai: daftar.length,
            label: 'Semua',
            status: Status.semua,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _Angka(nilai: negeri, label: 'Negeri', status: Status.negeri),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _Angka(
            nilai: daftar.length - negeri,
            label: 'Swasta',
            status: Status.swasta,
          ),
        ),
      ],
    );
  }
}

class _Angka extends StatelessWidget {
  const _Angka({
    required this.nilai,
    required this.label,
    required this.status,
  });

  final int nilai;
  final String label;
  final Status status;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    final aktif = p.status == status;
    return Material(
      color: aktif ? Warna.tinta : Warna.kartu,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: aktif ? Warna.tinta : Warna.garis),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => p.pilihStatus(status),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                angka(nilai),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                  color: aktif ? Colors.white : Warna.tinta,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  color: aktif ? Colors.white70 : Warna.redup,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
