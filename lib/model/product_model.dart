class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final int rating;
  final int reviews;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    this.rating = 4,
    this.reviews = 120,
  });
}