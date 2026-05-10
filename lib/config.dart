import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFFAF9EE);
  static const primary = Color(0xFFC8D400);
  static const primaryDark = Color(0xFF9AA800);
  static const text = Color(0xFF111111);
  static const surface = Color(0xFFFFFFFF);
  static const muted = Color(0xFF66615B);
  static const border = Color(0xFFE8E2D3);
  static const card = Color(0xFFFFFFFF);
}

class AppTextStyles {
  static const heroTitle = TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: AppColors.text, height: 1.05);
  static const heading = TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.text);
  static const sectionTitle = TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text);
  static const cardTitle = TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text);
  static const bodyText = TextStyle(fontSize: 15, height: 1.5, color: AppColors.text);
  static const smallLabel = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.muted);
  static const linkText = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primaryDark);
  static const largeCardTitle = TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white);
}

class AppSpacing {
  static const xs = 6.0;
  static const s = 12.0;
  static const m = 20.0;
  static const l = 28.0;
  static const xl = 36.0;
}

class AppRadius {
  static const small = 12.0;
  static const medium = 18.0;
  static const large = 24.0;
}

class AppAssets {
  AppAssets._();

  /// Bundled placeholder when a mock asset path has no file yet.
  static const placeholderSquare = 'assets/images/general-img-square.png';
}
