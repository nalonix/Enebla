import 'package:flutter/material.dart';
import '../config.dart';
import '../models/recipe.dart';
import '../screens/recipe/recipe_detail_screen.dart';
import 'safe_asset_image.dart';
import 'stat_chip.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecipeDetailScreen(recipeId: recipe.id),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.large),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppRadius.large),
                bottomLeft: Radius.circular(AppRadius.large),
              ),
              child: SafeAssetImage(
                assetPath: recipe.imageUrls.first,
                width: 110,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(AppRadius.small),
                      ),
                      child: Text(
                        recipe.category,
                        style: AppTextStyles.smallLabel,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(recipe.title, style: AppTextStyles.cardTitle),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        StatChip(
                          icon: Icons.schedule,
                          value: '${recipe.cookTimeMin}',
                          label: 'min',
                        ),
                        StatChip(
                          icon: Icons.local_fire_department,
                          value: '${recipe.calories}',
                          label: 'kcal',
                        ),
                        StatChip(
                          icon: Icons.star,
                          value: recipe.rating.toStringAsFixed(1),
                          label: 'rating',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
