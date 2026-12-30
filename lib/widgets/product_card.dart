import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'product_image.dart';

enum ProductCardLayout { grid, list }

class ProductCard extends StatelessWidget {
  final Product product;
  final ProductCardLayout layout;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.layout,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final bool isFavorite = appState.isWishlisted(product.id);

    if (layout == ProductCardLayout.list) {
      return _buildListCard(context, appState, isFavorite);
    }
    return _buildGridCard(context, appState, isFavorite);
  }

  Widget _buildGridCard(
    BuildContext context,
    AppState appState,
    bool isFavorite,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  ProductImage(
                    imageUrl: product.imageUrl,
                    category: product.category,
                  ),
                  if (product.promotionTag != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: _PromoBadge(
                        label: product.promotionTag!,
                        isSale: product.isOnSale,
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: _FavoriteButton(
                      isFavorite: isFavorite,
                      onPressed: () => appState.toggleWishlist(product.id),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      _ColorDots(colors: product.availableColors),
                      const Spacer(),
                      Text(
                        product.category.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: AppColors.pineGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.charcoal,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _PriceRow(product: product, compact: true),
                  const SizedBox(height: 4),
                  _RatingRow(
                    rating: product.rating,
                    reviewCount: product.reviewCount,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListCard(
    BuildContext context,
    AppState appState,
    bool isFavorite,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SizedBox(
                width: 128,
                child: AspectRatio(
                  aspectRatio: 0.85,
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      ProductImage(
                        imageUrl: product.imageUrl,
                        category: product.category,
                      ),
                      if (product.promotionTag != null)
                        Positioned(
                          top: 8,
                          left: 8,
                          child: _PromoBadge(
                            label: product.promotionTag!,
                            isSale: product.isOnSale,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.greenTint,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              product.category.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                                color: AppColors.pineGreen,
                              ),
                            ),
                          ),
                          const Spacer(),
                          _FavoriteButton(
                            isFavorite: isFavorite,
                            size: 32,
                            onPressed: () =>
                                appState.toggleWishlist(product.id),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.charcoal,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.mediumGrey,
                          height: 1.3,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          _ColorDots(colors: product.availableColors),
                          const Spacer(),
                          _RatingRow(
                            rating: product.rating,
                            reviewCount: product.reviewCount,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      _PriceRow(product: product),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PromoBadge extends StatelessWidget {
  final String label;
  final bool isSale;

  const _PromoBadge({required this.label, required this.isSale});

  @override
  Widget build(BuildContext context) {
    final bool useRed =
        isSale ||
        label == 'Limited Offer' ||
        label == 'Sale' ||
        label == 'Special Price';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: useRed ? AppColors.christmasRed : AppColors.pineGreen,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;
  final double size;

  const _FavoriteButton({
    required this.isFavorite,
    required this.onPressed,
    this.size = 30,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white.withValues(alpha: 0.94),
      shape: const CircleBorder(),
      elevation: 1,
      shadowColor: Colors.black26,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            size: size * 0.56,
            color: isFavorite ? AppColors.christmasRed : AppColors.charcoal,
          ),
        ),
      ),
    );
  }
}

class _ColorDots extends StatelessWidget {
  final List<ProductColor> colors;

  const _ColorDots({required this.colors});

  @override
  Widget build(BuildContext context) {
    final int visibleCount = colors.length > 4 ? 4 : colors.length;
    final int extra = colors.length - visibleCount;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < visibleCount; i++)
          Container(
            width: 11,
            height: 11,
            margin: const EdgeInsets.only(right: 4),
            decoration: BoxDecoration(
              color: colors[i].color,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.black.withValues(alpha: 0.2),
                width: 0.8,
              ),
            ),
          ),
        if (extra > 0)
          Text(
            '+$extra',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.mediumGrey,
            ),
          ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final Product product;
  final bool compact;

  const _PriceRow({required this.product, this.compact = false});

  @override
  Widget build(BuildContext context) {
    if (!product.isOnSale) {
      return Text(
        AppFormat.thb(product.price),
        style: TextStyle(
          fontSize: compact ? 14 : 15.5,
          fontWeight: FontWeight.w800,
          color: AppColors.charcoal,
        ),
      );
    }

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 2,
      children: <Widget>[
        Text(
          AppFormat.thb(product.discountPrice!),
          style: TextStyle(
            fontSize: compact ? 14.5 : 16,
            fontWeight: FontWeight.w800,
            color: AppColors.christmasRed,
          ),
        ),
        Text(
          AppFormat.thb(product.price),
          style: TextStyle(
            fontSize: compact ? 11 : 12,
            color: AppColors.mediumGrey,
            decoration: TextDecoration.lineThrough,
            decorationColor: AppColors.mediumGrey,
          ),
        ),
      ],
    );
  }
}

class _RatingRow extends StatelessWidget {
  final double rating;
  final int reviewCount;

  const _RatingRow({required this.rating, required this.reviewCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const Icon(Icons.star_rounded, size: 14, color: AppColors.starGold),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        const SizedBox(width: 2),
        Text(
          '($reviewCount)',
          style: const TextStyle(fontSize: 10.5, color: AppColors.mediumGrey),
        ),
      ],
    );
  }
}
