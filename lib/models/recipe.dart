class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> imageUrls;
  final int cookTimeMin;
  final int calories;
  final double rating;
  final int ratingCount;
  final String category;
  final List<String> ingredients;
  final List<String> instructions;
  final String cookId;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrls,
    required this.cookTimeMin,
    required this.calories,
    required this.rating,
    required this.ratingCount,
    required this.category,
    required this.ingredients,
    required this.instructions,
    required this.cookId,
  });
}
