import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:xii_rpl_3/model/album_model.dart';

class AlbumServices {
  static const String albumUrl = 'https://jsonplaceholder.typicode.com/albums';

  static Future<List<AlbumModel>> fetchAlbum() async {
    final response = await http.get(Uri.parse(albumUrl));

    if (response.statusCode == 200) {
      List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((item) => AlbumModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal Load Data Album');
    }
  }
}