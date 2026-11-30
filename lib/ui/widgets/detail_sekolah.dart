import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/tema.dart';
import '../../data/sekolah.dart';
import '../../state/sekolah_provider.dart';
import 'kotak_sekolah.dart';

// Lembar bawah berisi rincian satu sekolah. [saringKecamatan] dipanggil dari tombol "Sekolah lain di Kec. …".
Future<void> tampilkanDetail(
  BuildContext context,
  Sekolah sekolah, {
  required ValueChanged<String> saringKecamatan,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Warna.latar,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) =>
        _Detail(sekolah: sekolah, saringKecamatan: saringKecamatan),
  );
}

class _Detail extends StatelessWidget {
  const _Detail({required this.sekolah, required this.saringKecamatan});

  final Sekolah sekolah;
  final ValueChanged<String> saringKecamatan;

  Future<void> _bukaPeta(BuildContext context) async {
    final s = sekolah;
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${s.lat},${s.lon}',
    );
    final berhasil = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!berhasil && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Peta belum bisa dibuka.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SekolahProvider>();
    final s = sekolah;
    final disimpan = p.tersimpan(s);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        10,
        20,
        20 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Warna.garis,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KotakSekolah(sekolah: s, lebar: 76, tinggi: 76),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.nama,
                      style: const TextStyle(
                        fontSize: 20,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${s.labelJenjang} ${s.labelStatus} · Kec. ${s.kecamatan}',
                      style: const TextStyle(fontSize: 13, color: Warna.redup),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: disimpan ? 'Hapus dari tersimpan' : 'Simpan sekolah',
                onPressed: () => p.simpan(s),
                icon: Icon(disimpan ? Icons.bookmark : Icons.bookmark_border),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: Warna.kartu,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Warna.garis),
            ),
            child: Column(
              children: [
                _Baris(
                  ikon: Icons.verified_outlined,
                  label: 'Akreditasi',
                  nilai: s.akreditasi == null
                      ? 'Belum terakreditasi'
                      : '${s.akreditasi} (BAN-PDM)',
                ),
                _Baris(ikon: Icons.tag, label: 'NPSN', nilai: s.npsn),
                _Baris(
                  ikon: Icons.home_work_outlined,
                  label: 'Alamat',
                  nilai: '${s.alamat}, Kel. ${s.kelurahan}',
                ),
                _Baris(
                  ikon: Icons.place_outlined,
                  label: 'Kecamatan',
                  nilai: s.kecamatan,
                ),
                _Baris(
                  ikon: Icons.school_outlined,
                  label: 'Jenjang',
                  nilai: '${s.labelJenjang} · ${s.labelStatus}',
                  terakhir: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (s.lat != null && s.lon != null) ...[
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _bukaPeta(context),
                icon: const Icon(Icons.map_outlined, size: 19),
                label: const Text('Buka di Google Maps'),
                style: FilledButton.styleFrom(
                  backgroundColor: Warna.tinta,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: const StadiumBorder(),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.of(context).pop();
                saringKecamatan(s.kecamatan);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Warna.tinta,
                side: const BorderSide(color: Warna.garis),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: const StadiumBorder(),
              ),
              child: Text('Sekolah lain di Kec. ${s.kecamatan}'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris({
    required this.ikon,
    required this.label,
    required this.nilai,
    this.terakhir = false,
  });

  final IconData ikon;
  final String label;
  final String nilai;
  final bool terakhir;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        border: terakhir
            ? null
            : const Border(bottom: BorderSide(color: Warna.garis)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 19, color: Warna.redup),
          const SizedBox(width: 12),
          SizedBox(
            width: 86,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13.5, color: Warna.redup),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.35,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
