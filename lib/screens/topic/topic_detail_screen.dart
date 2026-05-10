import 'package:flutter/material.dart';
import '../../config.dart';
import '../../data/mock_topics.dart';
import '../../data/mock_recipes.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/safe_asset_image.dart';

class TopicDetailScreen extends StatelessWidget {
  final String topicId;

  const TopicDetailScreen({super.key, required this.topicId});

  @override
  Widget build(BuildContext context) {
    final topic = mockTopics.firstWhere((item) => item.id == topicId);
    final recipes = mockRecipes.where((recipe) => recipe.title.toLowerCase().contains(topic.title.toLowerCase()) || recipe.category.toLowerCase().contains(topic.title.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Topic'), backgroundColor: Colors.transparent, elevation: 0, foregroundColor: AppColors.text),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.large),
              child: SafeAssetImage(
                assetPath: topic.imageUrl,
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(topic.title, style: AppTextStyles.heading),
            const SizedBox(height: 10),
            Text(topic.description, style: AppTextStyles.bodyText.copyWith(color: Colors.black54)),
            const SizedBox(height: 16),
            Row(children: [
              _statChip('${topic.recipeCount} recipes'),
              const SizedBox(width: 10),
              _statChip('${topic.saves} saves'),
            ]),
            const SizedBox(height: 24),
            Column(children: recipes.map((recipe) => RecipeCard(recipe: recipe)).toList()),
          ],
        ),
      ),
    );
  }

  Widget _statChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.small), border: Border.all(color: AppColors.border)),
      child: Text(label, style: AppTextStyles.smallLabel.copyWith(color: AppColors.text)),
    );
  }
}
