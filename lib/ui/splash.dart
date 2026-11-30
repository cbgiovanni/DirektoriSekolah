import 'package:flutter/material.dart';

import '../core/tema.dart';
import 'widgets/logo.dart';

class Splash extends StatefulWidget {
  const Splash({super.key, required this.selesai});

  final VoidCallback selesai;

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  late final _gambar = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  );
  late final _pudar = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );

  @override
  void initState() {
    super.initState();
    _gambar.forward().then((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      await _pudar.forward();
      widget.selesai();
    });
  }

  @override
  void dispose() {
    _gambar.dispose();
    _pudar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_gambar, _pudar]),
      builder: (context, _) {
        final t = _gambar.value;
        final teks = antara(t, 0.72, 1);
        return IgnorePointer(
          ignoring: _pudar.value > 0,
          child: Opacity(
            opacity: 1 - _pudar.value,
            child: Material(
              color: Warna.latar,
              child: Center(
                child: Transform.scale(
                  scale: 1 + 0.06 * _pudar.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Logo(
                        ukuran: 148,
                        warna: Warna.tinta,
                        latar: Warna.latar,
                        tahap: TahapLogo(
                          pin: antara(t, 0, 0.3, Curves.easeOutBack),
                          badan: antara(t, 0.24, 0.44),
                          atap: antara(t, 0.38, 0.62),
                          sate: antara(t, 0.52, 0.92, Curves.linear),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Opacity(
                        opacity: teks,
                        child: Transform.translate(
                          offset: Offset(0, 10 * (1 - teks)),
                          child: const Column(
                            children: [
                              Text(
                                'Direktori Sekolah',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.5,
                                  color: Warna.tinta,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'SD dan SMP Kota Bandung',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: Warna.redup,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
