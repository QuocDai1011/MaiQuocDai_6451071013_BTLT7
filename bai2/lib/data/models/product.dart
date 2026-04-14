class Product {
  final String id;
  final String title;
  final double price;
  final String description;
  final int createdAt;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      createdAt: json['createdAt'] ?? 0,
    );
  }

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  DateTime get createdDate =>
      DateTime.fromMillisecondsSinceEpoch(createdAt * 1000);
}
