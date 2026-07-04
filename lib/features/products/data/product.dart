final class Product {
  const Product({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    return Product(
      id: id,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      price: id * 10000,
    );
  }

  final int id;
  final String title;
  final String thumbnailUrl;
  final int price;
}
