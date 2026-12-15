class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String unit;
  final String? imageUrl;
  final double stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.unit,
    this.imageUrl,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["id"] as int,
      name: json["name"] as String,
      description: (json["description"] ?? "").toString(),
      price: (json["price"] as num).toDouble(),
      unit: (json["unit"] ?? "kg").toString(),
      imageUrl: json["image_url"] as String?,
      stock: (json["stock"] as num).toDouble(),
    );
  }
}