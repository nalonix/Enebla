class Topic {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int recipeCount;
  final int saves;

  Topic({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.recipeCount,
    required this.saves,
  });
}
