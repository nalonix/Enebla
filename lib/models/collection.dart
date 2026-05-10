class Collection {
  final String id;
  final String title;
  final String description;
  final List<String> imageUrls;
  final int recipeCount;
  final int saves;
  final bool isPublic;
  final String cookId;

  Collection({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrls,
    required this.recipeCount,
    required this.saves,
    required this.isPublic,
    required this.cookId,
  });
}
