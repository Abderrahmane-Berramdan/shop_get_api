class ProductModel {
  final String title;
  final double price;
  final double rating;
  final double? discountPercentage;
  final int stock;
  final String description;
  final String category;
  final String thumbnail;
  final String? brand;
  final List images;

  ProductModel({
    required this.title,
    required this.brand,
    required this.category,
    required this.description,
    required this.thumbnail,
    required this.stock,
    required this.rating,
    required this.price,
    required this.discountPercentage,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json["title"],
      category: json["category"],
      description: json["description"],
      thumbnail: json["thumbnail"],
      stock: json["stock"],
      rating: json["rating"],
      price: json["price"],
      discountPercentage: double.tryParse(
        json["discountPercentage"].toString(),
      ),
      images: json["images"],
      brand: json["brand"] ?? "Food",
    );
  }
}
