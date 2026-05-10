import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../config.dart';
import '../../data/mock_cooks.dart';
import '../../data/mock_topics.dart';
import '../../providers/recipe_provider.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/recipe_card_large.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_chip.dart';
import '../../widgets/cook_avatar.dart';
import '../../widgets/topic_card.dart';
import '../../widgets/safe_asset_image.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trendingRecipes = ref.watch(trendingRecipesProvider);
    final allRecipes = ref.watch(recipesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good evening,',
                        style: AppTextStyles.smallLabel.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('Mila', style: AppTextStyles.heading),
                    ],
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.surface,
                    child: ClipOval(
                      child: SafeAssetImage(
                        assetPath: mockCooks.first.avatarUrl,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SectionHeader(
                title: 'Cook Now',
                actionText: 'See all',
                onActionTap: () => context.go('/search'),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => context.go('/recipe/${allRecipes.first.id}'),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.large),
                    color: AppColors.card,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppRadius.large),
                        ),
                        child: SafeAssetImage(
                          assetPath: allRecipes.first.imageUrls.first,
                          width: double.infinity,
                          height: 210,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              allRecipes.first.title,
                              style: AppTextStyles.cardTitle,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              allRecipes.first.description,
                              style: AppTextStyles.bodyText.copyWith(
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                StatChip(
                                  icon: Icons.schedule,
                                  value: '${allRecipes.first.cookTimeMin}',
                                  label: 'min',
                                ),
                                const SizedBox(width: 8),
                                StatChip(
                                  icon: Icons.local_fire_department,
                                  value: '${allRecipes.first.calories}',
                                  label: 'kcal',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Trending',
                actionText: 'More',
                onActionTap: () => context.go('/search'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: trendingRecipes.length,
                  itemBuilder: (context, index) {
                    final recipe = trendingRecipes[index];
                    return RecipeCardLarge(
                      recipe: recipe,
                      onTap: () => context.go('/recipe/${recipe.id}'),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(title: 'Popular Cooks', actionText: 'View all'),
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
                title: 'Topics',
                actionText: 'Explore',
                onActionTap: () => context.go('/search'),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: mockTopics.length,
                  itemBuilder: (context, index) {
                    final topic = mockTopics[index];
                    return TopicCard(
                      topic: topic,
                      onTap: () => context.go('/topic/${topic.id}'),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(title: 'All Recipes'),
              const SizedBox(height: 16),
              Column(
                children: allRecipes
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
