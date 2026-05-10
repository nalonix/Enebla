import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_recipes.dart';

class SearchQuery extends Notifier<String> {
  @override
  String build() => '';

  void update(String value) => state = value;

  void clear() => state = '';
}

final searchQueryProvider =
    NotifierProvider<SearchQuery, String>(SearchQuery.new);

final filteredRecipesProvider = Provider((ref) {
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();
  final recipes = mockRecipes;
  if (query.isEmpty) {
    return recipes;
  }

  return recipes.where((recipe) {
    return recipe.title.toLowerCase().contains(query) ||
        recipe.category.toLowerCase().contains(query) ||
        recipe.description.toLowerCase().contains(query);
  }).toList();
});
