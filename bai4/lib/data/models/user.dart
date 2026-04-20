class User {
  String _id;
  String _name;
  String _phone;
  DateTime _createAt;

  User(this._id, this._name, this._phone, this._createAt);

  String get id => _id;
  String get name => _name;
  String get phone => _phone;
  DateTime get createAt => _createAt;

  set id(String value) => _id = value;
  set name(String value) => _name = value;
  set phone(String value) => _phone = value;
  set createAt(DateTime value) => _createAt = value;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      json["id"].toString(),
      json["name"].toString(),
      json["phone"].toString(),
      DateTime.fromMillisecondsSinceEpoch((json["createdAt"] as int) * 1000),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': _name,
      'phone': _phone,
      'createAt': _createAt.millisecondsSinceEpoch ~/ 10000,
    };
  }
}
