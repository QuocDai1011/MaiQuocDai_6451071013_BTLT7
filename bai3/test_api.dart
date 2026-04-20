import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('=== TEST API ===');

  final url = 'https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/posts';

  try {
    print('Đang gọi API: $url');

    final data = {
      'name': 'Test Name',
      'content': 'Test Content',
      'createdAt': DateTime.now().millisecondsSinceEpoch ~/ 1000,
    };

    print('Data gửi đi: ${jsonEncode(data)}');

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('✅ SUCCESS!');
    } else {
      print('❌ FAILED!');
    }
  } catch (e) {
    print('❌ ERROR: $e');
  }
}
