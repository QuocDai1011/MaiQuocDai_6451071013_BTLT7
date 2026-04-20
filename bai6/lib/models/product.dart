class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final int createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: (json['price'] ?? 0).toDouble(),
      createdAt: json['createdAt'] ?? 0,
    );
  }

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
}
