class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final String imageUrl;
  final List<String> images;
  final String description;
  final double rating;
  final int reviews;
  final bool isFeatured;
  final List<String> sizes;
  final List<String> colors;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.images = const [],
    required this.description,
    this.rating = 0.0,
    this.reviews = 0,
    this.isFeatured = false,
    this.sizes = const [],
    this.colors = const [],
  });
}
