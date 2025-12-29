class view {
  static List<item> product = [];
}

class item {
  final num id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String image;

  item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });

  factory item.fromMap(Map<String, dynamic> map) {
    return item(
      id: map["id"],
      name: map["name"],
      desc: map["desc"],
      price: map["price"],
      image: map["image"],
      color: map["color"],
    );
  }
  toMap() => {
    "id": id,
    "name": name,
    "desc": desc,
    "price": price,
    "image": image,
    "color": color,
  };
}
