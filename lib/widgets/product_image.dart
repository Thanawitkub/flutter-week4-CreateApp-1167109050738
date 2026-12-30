import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final String category;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const ProductImage({
    super.key,
    required this.imageUrl,
    this.category = 'All',
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  IconData _placeholderIcon() {
    switch (category) {
      case 'Men':
        return Icons.checkroom_outlined;
      case 'Women':
        return Icons.dry_cleaning_outlined;
      case 'Kids':
        return Icons.child_care_outlined;
      case 'Baby':
        return Icons.crib_outlined;
      default:
        return Icons.shopping_bag_outlined;
    }
  }

  Widget _buildFallback() {
    return Container(
      color: AppColors.surfaceLight,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(_placeholderIcon(), size: 32, color: AppColors.pineGreen),
          const SizedBox(height: 6),
          Text(
            'SWAG HOUSE',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: AppColors.charcoal.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget image = Image.network(
      imageUrl,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder:
          (
            BuildContext context,
            Widget child,
            ImageChunkEvent? loadingProgress,
          ) {
            if (loadingProgress == null) return child;
            return Container(
              color: AppColors.surfaceLight,
              alignment: Alignment.center,
              child: const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.pineGreen,
                ),
              ),
            );
          },
      errorBuilder:
          (BuildContext context, Object error, StackTrace? stackTrace) {
            return _buildFallback();
          },
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }
}
