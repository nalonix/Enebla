import 'package:flutter/material.dart';
import '../config.dart';

/// Loads [assetPath] and shows [AppAssets.placeholderSquare] if the file is missing.
class SafeAssetImage extends StatelessWidget {
  const SafeAssetImage({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.alignment = Alignment.center,
  });

  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: fit,
      width: width,
      height: height,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) => Image.asset(
        AppAssets.placeholderSquare,
        fit: fit,
        width: width,
        height: height,
        alignment: alignment,
      ),
    );
  }
}
