import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:xii_rpl_3/model/jadwal_sholat.dart';

class JadwalService {
  static Future<List<JadwalModel>> fetchJadwal() async {
    final response = await http.get(Uri.parse('https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master/adzan/semarang/2019/12.json')); // Ganti ke URL API asli

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => JadwalModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat jadwal');
    }
  }
}
