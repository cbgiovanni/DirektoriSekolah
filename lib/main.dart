import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/tema.dart';
import 'data/sekolah_repository.dart';
import 'state/sekolah_provider.dart';
import 'ui/beranda_screen.dart';
import 'ui/splash.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
  );
  runApp(
    ChangeNotifierProvider(
      create: (_) => SekolahProvider(SekolahRepository()),
      child: const AplikasiSekolah(),
    ),
  );
}

class AplikasiSekolah extends StatefulWidget {
  const AplikasiSekolah({super.key, this.splash = true});

  final bool splash;

  @override
  State<AplikasiSekolah> createState() => _AplikasiSekolahState();
}

class _AplikasiSekolahState extends State<AplikasiSekolah> {
  late bool _splash = widget.splash;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Direktori Sekolah Bandung',
      debugShowCheckedModeBanner: false,
      theme: temaAplikasi(),
      // Splash menumpuk di atas layar utama lalu dilepas: aplikasi tetap satu halaman.
      home: Stack(
        children: [
          const BerandaScreen(),
          if (_splash) Splash(selesai: () => setState(() => _splash = false)),
        ],
      ),
    );
  }
}
