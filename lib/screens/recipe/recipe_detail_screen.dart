import 'package:flutter/material.dart';
import '../../config.dart';
import '../../data/mock_recipes.dart';
import '../../data/mock_cooks.dart';
import '../../widgets/safe_asset_image.dart';
import '../../widgets/stat_chip.dart';

class RecipeDetailScreen extends StatelessWidget {
  final String recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    final recipe = mockRecipes.firstWhere((item) => item.id == recipeId);
    final cook = mockCooks.firstWhere((item) => item.id == recipe.cookId);

    return Scaffold(
      appBar: AppBar(title: const Text('Recipe details'), backgroundColor: Colors.transparent, elevation: 0, foregroundColor: AppColors.text),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.large),
              child: SafeAssetImage(
                assetPath: recipe.imageUrls.first,
                width: double.infinity,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 18),
            Text(recipe.title, style: AppTextStyles.heading),
            const SizedBox(height: 10),
            Text(recipe.description, style: AppTextStyles.bodyText.copyWith(color: Colors.black54)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                StatChip(icon: Icons.schedule, value: '${recipe.cookTimeMin}', label: 'min'),
                StatChip(icon: Icons.local_fire_department, value: '${recipe.calories}', label: 'kcal'),
                StatChip(icon: Icons.star, value: recipe.rating.toStringAsFixed(1), label: 'rating'),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.surface,
                  child: ClipOval(
                    child: SafeAssetImage(
                      assetPath: cook.avatarUrl,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cook.name, style: AppTextStyles.cardTitle),
                    const SizedBox(height: 4),
                    Text('@${cook.username}', style: AppTextStyles.smallLabel),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Ingredients', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 12),
            ...recipe.ingredients.map((ingredient) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.circle, size: 8, color: AppColors.primaryDark),
                      const SizedBox(width: 10),
                      Expanded(child: Text(ingredient, style: AppTextStyles.bodyText)),
                    ],
                  ),
                )),
            const SizedBox(height: 24),
            Text('Instructions', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 12),
            ...recipe.instructions.asMap().entries.map((entry) {
              final index = entry.key + 1;
              final step = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$index.', style: AppTextStyles.cardTitle.copyWith(fontSize: 14)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(step, style: AppTextStyles.bodyText)),
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.large)), padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Save recipe', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
