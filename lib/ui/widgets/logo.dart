import 'package:flutter/material.dart';

import '../../core/tema.dart';

// Logo: penanda lokasi berisi menara Gedung Sate (tiga ornamen tusuk sate di atas atap bertingkat).
// Digambar dengan CustomPainter pada kotak 256×256 agar tiap bagian bisa dianimasikan di splash.
class Logo extends StatelessWidget {
  const Logo({
    super.key,
    this.ukuran = 40,
    this.tahap = const TahapLogo.selesai(),
    this.warna = Warna.tinta,
    this.latar = Warna.latar,
  });

  final double ukuran;
  final TahapLogo tahap;
  final Color warna;
  final Color latar;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(ukuran),
      painter: _LogoPainter(tahap, warna, latar),
    );
  }
}

class TahapLogo {
  const TahapLogo({
    required this.pin,
    required this.badan,
    required this.atap,
    required this.sate,
  });
  const TahapLogo.selesai() : pin = 1, badan = 1, atap = 1, sate = 1;

  final double pin;
  final double badan;
  final double atap;
  final double sate;
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.t, this.warna, this.latar);

  final TahapLogo t;
  final Color warna;
  final Color latar;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 256);
    Paint cat(Color c, double a) =>
        Paint()..color = c.withValues(alpha: a.clamp(0.0, 1.0));

    // Pin: lingkaran r90 di (128,110) dengan ujung bawah bersudut 45°, membesar dari ujungnya.
    canvas.save();
    canvas.translate(128, 236.8);
    canvas.scale(t.pin);
    canvas.translate(-128, -236.8);
    final pin = Path()
      ..moveTo(128, 236.8)
      ..lineTo(64.4, 173.2)
      ..arcToPoint(
        const Offset(191.6, 173.2),
        radius: const Radius.circular(90),
        largeArc: true,
      )
      ..close();
    canvas.drawPath(pin, cat(warna, t.pin));
    canvas.restore();
    if (t.pin < 0.6) return;

    // Badan gedung dengan pintu, naik dari bawah.
    if (t.badan > 0) {
      canvas.save();
      canvas.translate(0, 14 * (1 - t.badan));
      canvas.drawRect(
        const Rect.fromLTRB(86, 134, 170, 176),
        cat(latar, t.badan),
      );
      final pintu = Path()
        ..moveTo(118, 176)
        ..lineTo(118, 160)
        ..arcToPoint(const Offset(138, 160), radius: const Radius.circular(10))
        ..lineTo(138, 176)
        ..close();
      canvas.drawPath(pintu, cat(warna, t.badan));
      canvas.restore();
    }

    // Dua tingkat atap, bawah lalu atas.
    void atap(double mulai, List<Offset> titik) {
      final p = ((t.atap - mulai) / 0.5).clamp(0.0, 1.0);
      if (p == 0) return;
      canvas.save();
      canvas.translate(0, -10 * (1 - p));
      canvas.drawPath(Path()..addPolygon(titik, true), cat(latar, p));
      canvas.restore();
    }

    atap(0, const [
      Offset(84, 110),
      Offset(172, 110),
      Offset(186, 128),
      Offset(70, 128),
    ]);
    atap(0.5, const [
      Offset(104, 86),
      Offset(152, 86),
      Offset(164, 104),
      Offset(92, 104),
    ]);

    // Tusuk sate: tiang tumbuh, lalu tiga ornamen muncul satu per satu dari bawah.
    if (t.sate > 0) {
      final g = cat(latar, 1);
      final tinggi = 50 * (t.sate / 0.4).clamp(0.0, 1.0);
      canvas.drawRect(Rect.fromLTRB(125.5, 86 - tinggi, 130.5, 86), g);
      const pusat = [75.0, 61.0, 47.0];
      for (var i = 0; i < pusat.length; i++) {
        final p = ((t.sate - 0.35 - i * 0.2) / 0.25).clamp(0.0, 1.0);
        if (p == 0) continue;
        final s = Curves.easeOutBack.transform(p);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(128, pusat[i]),
            width: 16 * s,
            height: 11 * s,
          ),
          g,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_LogoPainter old) =>
      old.t != t || old.warna != warna || old.latar != latar;
}

// Kemajuan antara [mulai, selesai] pada kurva, untuk menyusun urutan animasi.
double antara(
  double t,
  double mulai,
  double selesai, [
  Curve kurva = Curves.easeOutCubic,
]) => kurva.transform(((t - mulai) / (selesai - mulai)).clamp(0.0, 1.0));
