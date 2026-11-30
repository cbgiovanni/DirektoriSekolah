import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../state/sekolah_provider.dart';

class KartuSorotan extends StatelessWidget {
  const KartuSorotan({
    super.key,
    required this.kecamatan,
    required this.jumlah,
  });

  final String kecamatan;
  final int jumlah;

  @override
  Widget build(BuildContext context) {
    final p = context.read<SekolahProvider>();
    return Material(
      color: Warna.sage,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => p.pilihKecamatan(kecamatan),
        child: SizedBox(
          height: 200,
          child: Stack(
            children: [
              Positioned(
                right: 22,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$jumlah',
                      style: const TextStyle(
                        fontSize: 72,
                        height: 1,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -3,
                        color: Warna.tinta,
                      ),
                    ),
                    const Text(
                      'sekolah',
                      style: TextStyle(fontSize: 13, color: Color(0xFF4F5247)),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Sekolah terbanyak',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Warna.tinta,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Sisakan ruang untuk ilustrasi di kanan; nama panjang turun ke baris kedua.
                    SizedBox(
                      width: 180,
                      child: Text(
                        'Kec. $kecamatan',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 22,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.4,
                          color: Warna.tinta,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SD dan SMP di kecamatan ini',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4F5247),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Warna.tinta,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Lihat sekolahnya',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward,
                            size: 15,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
