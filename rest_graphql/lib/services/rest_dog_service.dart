import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dog_model.dart';

class RestDogService {
  final String url = "https://dogapi.dog/api/v2/breeds";

  Future<List<Dog>> getDogs() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      List list = data["data"];

      return list.map((dog) => Dog.fromJson(dog)).toList();
    } else {
      throw Exception("Error loading dogs");
    }
  }
}
