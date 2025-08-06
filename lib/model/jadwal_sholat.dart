class JadwalModel {
  final String imsyak;
  final String shubuh;
  final String dzuhur;
  final String tanggal;
  final String terbit;
  final String magrib;
  final String isya;
  final String dhuha;
  final String ashr;

  JadwalModel({
    required this.imsyak,
    required this.shubuh,
    required this.dzuhur,
    required this.tanggal,
    required this.terbit,
    required this.magrib,
    required this.isya,
    required this.dhuha,
    required this.ashr,
  });

  factory JadwalModel.fromJson(Map<String, dynamic> json) {
    return JadwalModel(
      imsyak: json['imsyak'] ?? '',
      shubuh: json['shubuh'] ?? '',
      dzuhur: json['dzuhur'] ?? '',
      tanggal: json['tanggal'] ?? '',
      terbit: json['terbit'] ?? '',
      magrib: json['magrib'] ?? '',
      isya: json['isya'] ?? '',
      dhuha: json['dhuha'] ?? '',
      ashr: json['ashr'] ?? '',
    );
  }
}
