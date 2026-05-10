import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config.dart';
import '../../data/mock_cooks.dart';
import '../../providers/search_provider.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/cook_avatar.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(searchQueryProvider);
    final recipes = ref.watch(filteredRecipesProvider);
    final categories = [
      '🥗 Salads',
      '🍜 Bowls',
      '🥪 Sandwiches',
      '🍝 Pasta',
      '🍰 Desserts',
      '🌮 Tacos',
      '🥞 Breakfast',
      '🍲 Soups',
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Search recipes',
                actionText: 'Clear',
                onActionTap: () =>
                    ref.read(searchQueryProvider.notifier).clear(),
              ),
              const SizedBox(height: 16),
              TextField(
                onChanged: (value) =>
                    ref.read(searchQueryProvider.notifier).state = value,
                decoration: InputDecoration(
                  hintText: 'Search for recipes, ingredients, or cooks',
                  filled: true,
                  fillColor: AppColors.surface,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.large),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('Categories', style: AppTextStyles.sectionTitle),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: categories.map((category) {
                  return ActionChip(
                    label: Text(category, style: AppTextStyles.smallLabel),
                    backgroundColor: AppColors.surface,
                    onPressed: () =>
                        ref.read(searchQueryProvider.notifier).state = category
                            .toLowerCase(),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              SectionHeader(title: 'Popular cooks'),
              const SizedBox(height: 16),
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final cook = mockCooks[index];
                    return CookAvatar(cook: cook, showDetails: true);
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 18),
                  itemCount: mockCooks.length,
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Recipes',
                actionText: query.isNotEmpty ? 'Reset' : null,
                onActionTap: query.isNotEmpty
                    ? () => ref.read(searchQueryProvider.notifier).clear()
                    : null,
              ),
              const SizedBox(height: 16),
              Column(
                children: recipes
                    .map((recipe) => RecipeCard(recipe: recipe))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
