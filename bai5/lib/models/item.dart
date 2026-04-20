class Item {
  String _id;
  String _name;
  int _quantity;

  Item(this._id, this._name, this._quantity);

  String get id => _id;
  String get name => _name;
  int get quantity => _quantity;

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      json["id"].toString(),
      json["name"].toString(),
      json["quantity"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"name": _name, "quantity": _quantity};
  }
}
