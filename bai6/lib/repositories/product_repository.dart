import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductRepository {
  static const String baseUrl =
      'https://69e1cb2db1cb62b9f3173d84.mockapi.io/api/blt7';

  // Tìm kiếm sản phẩm theo keyword
  Future<List<Product>> searchProducts(String keyword) async {
    try {
      // Nếu keyword rỗng, lấy tất cả sản phẩm
      final url = keyword.isEmpty
          ? '$baseUrl/items'
          : '$baseUrl/items?search=$keyword';

      print('=== SEARCH API ===');
      print('URL: $url');
      print('Keyword: $keyword');

      final response = await http
          .get(Uri.parse(url))
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout');
            },
          );

      print('Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print('Số lượng sản phẩm: ${jsonData.length}');

        // Filter theo keyword ở client side (vì MockAPI không hỗ trợ search)
        final products = jsonData
            .map((json) => Product.fromJson(json))
            .where(
              (product) =>
                  keyword.isEmpty ||
                  product.name.toLowerCase().contains(keyword.toLowerCase()) ||
                  product.description.toLowerCase().contains(
                    keyword.toLowerCase(),
                  ),
            )
            .toList();

        print('Số lượng sau filter: ${products.length}');
        return products;
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      print('=== LỖI ===');
      print('Error: $e');
      rethrow;
    }
  }

  // Lấy tất cả sản phẩm
  Future<List<Product>> getAllProducts() async {
    return searchProducts('');
  }
}
