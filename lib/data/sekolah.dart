enum Jenjang { sd, smp }

class Sekolah {
  const Sekolah({
    required this.npsn,
    required this.nama,
    required this.jenjang,
    required this.negeri,
    required this.alamat,
    required this.kelurahan,
    required this.kecamatan,
    this.akreditasi,
    this.lat,
    this.lon,
  });

  factory Sekolah.dariJson(Map<String, dynamic> j) => Sekolah(
    npsn: j['npsn'] as String,
    nama: j['nama'] as String,
    jenjang: j['jenjang'] == 'SD' ? Jenjang.sd : Jenjang.smp,
    negeri: j['negeri'] as bool,
    alamat: j['alamat'] as String,
    kelurahan: j['kelurahan'] as String,
    kecamatan: j['kecamatan'] as String,
    akreditasi: j['akreditasi'] as String?,
    lat: (j['lat'] as num?)?.toDouble(),
    lon: (j['lon'] as num?)?.toDouble(),
  );

  final String npsn;
  final String nama;
  final Jenjang jenjang;
  final bool negeri;
  final String alamat;
  final String kelurahan;
  final String kecamatan;
  final String? akreditasi;
  final double? lat;
  final double? lon;

  String get labelJenjang => jenjang == Jenjang.sd ? 'SD' : 'SMP';
  String get labelStatus => negeri ? 'Negeri' : 'Swasta';
}
