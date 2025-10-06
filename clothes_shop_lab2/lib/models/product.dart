class Product {
  final String title;
  final String brand;
  final String price;
  final String? oldPrice;
  final String discount;
  final String imagePath;
  final String description;
  final double rating;
  final int reviewCount;
  final bool isNew;

  Product({
    required this.title,
    required this.brand,
    required this.price,
    this.oldPrice,
    required this.discount,
    required this.imagePath,
    required this.description,
    required this.rating,
    required this.reviewCount,
    this.isNew = false,
  });
}