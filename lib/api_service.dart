import 'dart:convert';
import 'package:http/http.dart' as http;
import 'photo_model.dart';

class ApiService {
  Future<List<Photo>> fetchPhotos() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/photos');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      List<Photo> photos = body.take(50).map((item) => Photo.fromJson(item)).toList();
      return photos;
    } else {
      throw "image failed to load";
    }
  }
}