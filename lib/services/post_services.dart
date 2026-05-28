import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class PostServices {
  //membuat function getPosts untuk mengambil data post dari API
  static Future<List<PostModel>> getPosts() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

    if (response.statusCode == 200) {
      //jika berhasil mengambil data.
      List data = json.decode(response.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    } 
    else {
      //jika response gagal mengambil data.
      throw Exception('Gagal Mengambil Data');
    }
  }

}