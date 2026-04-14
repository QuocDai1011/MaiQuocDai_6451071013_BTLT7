class User {
  final String id;
  final String name;
  final String phone;
  final String createdAt;

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }
}
