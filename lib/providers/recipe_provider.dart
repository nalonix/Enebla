import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_recipes.dart';
import '../models/recipe.dart';

final recipesProvider = Provider<List<Recipe>>((ref) => mockRecipes);

final trendingRecipesProvider = Provider<List<Recipe>>((ref) {
  final allRecipes = ref.watch(recipesProvider);
  return allRecipes.where((recipe) => recipe.rating >= 4.6).toList();
});

class SavedRecipeIds extends Notifier<List<String>> {
  @override
  List<String> build() => [];
}

final savedRecipeIdsProvider =
    NotifierProvider<SavedRecipeIds, List<String>>(SavedRecipeIds.new);

final savedRecipesProvider = Provider<List<Recipe>>((ref) {
  final allRecipes = ref.watch(recipesProvider);
  final savedIds = ref.watch(savedRecipeIdsProvider);
  return allRecipes.where((recipe) => savedIds.contains(recipe.id)).toList();
});
