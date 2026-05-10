import 'package:flutter/material.dart';
import '../config.dart';
import '../models/cook.dart';
import 'safe_asset_image.dart';

class CookAvatar extends StatelessWidget {
  final Cook cook;
  final bool showDetails;

  const CookAvatar({super.key, required this.cook, this.showDetails = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.surface,
            child: ClipOval(
              child: SafeAssetImage(
                assetPath: cook.avatarUrl,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        if (showDetails) ...[
          const SizedBox(height: 10),
          SizedBox(
            width: 104,
            child: Text(
              cook.name,
              style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 104,
            child: Text(
              '@${cook.username}',
              style: AppTextStyles.smallLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
