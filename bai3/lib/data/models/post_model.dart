class PostModel {
  String _id;
  String _name;
  String _content;
  DateTime _createAt;

  PostModel({
    required String id,
    required String name,
    required String content,
    required DateTime createAt,
  }) : _id = id,
       _name = name,
       _content = content,
       _createAt = createAt;

  // Getters
  String get id => _id;
  String get name => _name;
  String get content => _content;
  DateTime get createAt => _createAt;

  // Setters
  set id(String value) => _id = value;
  set name(String value) => _name = value;
  set content(String value) => _content = value;
  set createAt(DateTime value) => _createAt = value;

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'].toString(),
      name: json['name'].toString(),
      content: json['content'].toString(),
      createAt: DateTime.fromMillisecondsSinceEpoch(
        (json['createdAt'] as int) * 1000,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': _name,
      'content': _content,
      'createdAt': _createAt.millisecondsSinceEpoch ~/ 1000,
    };
  }
}
