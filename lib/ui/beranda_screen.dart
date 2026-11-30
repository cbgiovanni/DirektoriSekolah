import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/tema.dart';
import '../state/sekolah_provider.dart';
import 'widgets/chip_filter.dart';
import 'widgets/detail_sekolah.dart';
import 'widgets/kartu_sekolah.dart';
import 'widgets/kartu_sorotan.dart';
import 'widgets/kepala.dart';
import 'widgets/kolom_cari.dart';
import 'widgets/kosong.dart';
import 'widgets/ringkasan.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  final _gulir = ScrollController();

  @override
  void initState() {
    super.initState();
    // Muat 10 sekolah berikutnya saat daftar hampir mencapai bawah.
    _gulir.addListener(() {
      if (_gulir.position.extentAfter < 400) {
        context.read<SekolahProvider>().muatLagi();
      }
    });
  }

  @override
  void dispose() {
    _gulir.dispose();
    super.dispose();
  }

  void _saringKecamatan(String kecamatan) {
    context.read<SekolahProvider>().pilihKecamatan(kecamatan);
    _gulir.animateTo(
      0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    final hasil = p.hasil;
    final teratas = p.kecamatanTerbanyak;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            controller: _gulir,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              const Kepala(),
              const SizedBox(height: 22),
              const Text(
                'Cari SD dan SMP\ndi Kota Bandung',
                style: TextStyle(
                  fontSize: 30,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 18),
              const KolomCari(),
              const SizedBox(height: 14),
              const ChipFilter(),
              if (p.kecamatan != null) ...[
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: _PilKecamatan(nama: p.kecamatan!),
                ),
              ],
              const SizedBox(height: 20),
              if (!p.siap)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                    child: CircularProgressIndicator(color: Warna.tinta),
                  ),
                )
              else ...[
                if (teratas != null &&
                    p.cari.isEmpty &&
                    p.kecamatan == null) ...[
                  KartuSorotan(kecamatan: teratas.nama, jumlah: teratas.jumlah),
                  const SizedBox(height: 14),
                ],
                const Ringkasan(),
                const SizedBox(height: 24),
                if (hasil.isNotEmpty) ...[
                  Row(
                    children: [
                      const Text(
                        'Daftar sekolah',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${hasil.length}',
                        style: const TextStyle(
                          fontSize: 15,
                          color: Warna.redup,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final s in p.terlihat)
                    KartuSekolah(
                      sekolah: s,
                      onTap: () => tampilkanDetail(
                        context,
                        s,
                        saringKecamatan: _saringKecamatan,
                      ),
                    ),
                  _Ujung(memuat: p.memuat, adaLagi: p.adaLagi),
                ] else
                  Kosong(
                    tersimpan: p.filter == Filter.tersimpan && p.cari.isEmpty,
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PilKecamatan extends StatelessWidget {
  const _PilKecamatan({required this.nama});

  final String nama;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Warna.sage,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.read<SekolahProvider>().pilihKecamatan(null),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 10, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.place_outlined, size: 16),
              const SizedBox(width: 6),
              Text(
                'Kec. $nama',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.close, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _Ujung extends StatelessWidget {
  const _Ujung({required this.memuat, required this.adaLagi});

  final bool memuat;
  final bool adaLagi;

  @override
  Widget build(BuildContext context) {
    if (memuat || adaLagi) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: Warna.tinta,
            ),
          ),
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.only(top: 12),
      child: Text(
        'Sumber: Data Referensi Kemendikdasmen, diambil 14 November 2026.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, color: Warna.redup),
      ),
    );
  }
}
