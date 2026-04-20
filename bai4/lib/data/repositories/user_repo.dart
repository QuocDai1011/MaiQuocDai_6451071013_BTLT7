import 'dart:convert';

import 'package:bai4/data/models/user.dart';
import 'package:http/http.dart' as http;

class UserRepo {
  static const String apiUrl =
      "https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/user";

  Future<User> getUserById(String id) async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 201 || response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return User.fromJson(jsonData);
      } else {
        throw Exception("Faile");
      }
    } catch (e) {
      print(e);
      throw Exception("Error fetching");
    }
  }
}
