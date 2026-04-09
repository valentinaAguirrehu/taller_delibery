class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int deliveryTime;
  final String imagePath;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    required this.imagePath,
    required this.category,
  });
}
