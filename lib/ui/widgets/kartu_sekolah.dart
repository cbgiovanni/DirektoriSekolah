import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/tema.dart';
import '../../data/sekolah.dart';
import '../../state/sekolah_provider.dart';
import 'kotak_sekolah.dart';

class KartuSekolah extends StatelessWidget {
  const KartuSekolah({super.key, required this.sekolah, required this.onTap});

  final Sekolah sekolah;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    final disimpan = p.tersimpan(sekolah);
    final s = sekolah;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Warna.kartu,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Warna.garis),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              KotakSekolah(sekolah: s),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            s.nama,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15.5,
                              height: 1.2,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 32,
                          height: 32,
                          child: IconButton(
                            tooltip: disimpan
                                ? 'Hapus dari tersimpan'
                                : 'Simpan sekolah',
                            padding: EdgeInsets.zero,
                            onPressed: () => p.simpan(s),
                            icon: Icon(
                              disimpan ? Icons.bookmark : Icons.bookmark_border,
                              size: 21,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      s.alamat,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Warna.redup,
                      ),
                    ),
                    Text(
                      '${s.kelurahan}, Kec. ${s.kecamatan}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Warna.redup,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'NPSN ${s.npsn}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Warna.redup,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: s.negeri ? Warna.tinta : Warna.kartu,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Warna.tinta),
                          ),
                          child: Text(
                            '${s.labelJenjang} ${s.labelStatus}',
                            style: TextStyle(
                              color: s.negeri ? Colors.white : Warna.tinta,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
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
