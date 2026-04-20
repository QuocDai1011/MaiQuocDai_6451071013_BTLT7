import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/feed.dart';

class FeedRepository {
  static const String apiUrl =
      'https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7/feeds';

  Future<List<Feed>> getFeeds() async {
    try {
      print('=== FETCHING FEEDS ===');
      print('URL: $apiUrl');

      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout');
            },
          );

      print('Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print('Số lượng feeds: ${jsonData.length}');

        final feeds = jsonData.map((json) => Feed.fromJson(json)).toList();

        // Sắp xếp theo thời gian mới nhất
        feeds.sort((a, b) => b.createdAt.compareTo(a.createdAt));

        return feeds;
      } else {
        throw Exception('Failed to load feeds: ${response.statusCode}');
      }
    } catch (e) {
      print('=== LỖI ===');
      print('Error: $e');
      rethrow;
    }
  }
}
