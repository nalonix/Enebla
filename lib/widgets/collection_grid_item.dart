import 'package:flutter/material.dart';
import '../config.dart';
import '../models/collection.dart';
import 'safe_asset_image.dart';

class CollectionGridItem extends StatelessWidget {
  final Collection collection;

  const CollectionGridItem({super.key, required this.collection});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.large),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppRadius.large),
                topRight: Radius.circular(AppRadius.large),
              ),
              child: GridView.count(
                crossAxisCount: 2,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                children: collection.imageUrls
                    .map(
                      (url) => SafeAssetImage(
                        assetPath: url,
                        fit: BoxFit.cover,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  collection.title,
                  style: AppTextStyles.cardTitle.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  '${collection.recipeCount} recipes',
                  style: AppTextStyles.smallLabel,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
