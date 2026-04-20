import 'dart:convert';

import 'package:bai5/models/item.dart';
import 'package:http/http.dart' as http;

class ItemRepository {
  static const api =
      "https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/items/";

  Future<List<Item>> GetAll() async {
    try {
      final response = await http.get(Uri.parse(api));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Item.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load items: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  Future<bool> deleteItem(String id) async {
    final response = await http.delete(Uri.parse("$api$id"));

    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    }

    return false;
  }
}
