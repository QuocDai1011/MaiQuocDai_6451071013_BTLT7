import 'dart:convert';
import 'package:bai3/data/models/post_model.dart';
import 'package:http/http.dart' as http;

class PostRepository {
  static const String apiUrl =
      "https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/posts";

  Future<String> createNewPost(PostModel postModel) async {
    try {
      print('=== DEBUG: Bắt đầu tạo post ===');
      print('URL: $apiUrl');
      print('Data gửi đi: ${jsonEncode(postModel.toJson())}');

      final response = await http
          .post(
            Uri.parse(apiUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(postModel.toJson()),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout sau 30 giây');
            },
          );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        return "Tạo post thành công";
      } else {
        throw Exception("Lỗi: ${response.statusCode} - ${response.body}");
      }
    } catch (e) {
      print('=== LỖI: $e ===');
      rethrow;
    }
  }
}
