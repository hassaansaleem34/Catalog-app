class view {
  static final product = [
    item(
      id: 1,
      name: "iPhone X Max",
      desc: "Apple iPhone X Max 64GB - Face ID supported",
      price: 899,
      color: "black", // Black
      image: "ha/ga/6009875cv12d.jpg",
    ),
  ];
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
}
