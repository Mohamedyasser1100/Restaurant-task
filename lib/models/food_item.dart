class FoodItem {
  final String name;
  final String imageUrl;
  final int? price;
  final bool isTrending;

  FoodItem({
    required this.name,
    required this.imageUrl,
    this.price,
    this.isTrending = false,
  });
}
