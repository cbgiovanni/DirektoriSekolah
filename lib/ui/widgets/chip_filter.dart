import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';

const _label = {
  Filter.semua: 'Semua',
  Filter.sd: 'SD',
  Filter.smp: 'SMP',
  Filter.tersimpan: 'Tersimpan',
};

class ChipFilter extends StatelessWidget {
  const ChipFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: Filter.values.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final f = Filter.values[i];
          final aktif = p.filter == f;
          return GestureDetector(
            onTap: () => p.pilihFilter(f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: aktif ? Warna.tinta : Warna.kartu,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: aktif ? Warna.tinta : Warna.garis),
              ),
              child: Text(
                _label[f]!,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: aktif ? Colors.white : Warna.tinta,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
