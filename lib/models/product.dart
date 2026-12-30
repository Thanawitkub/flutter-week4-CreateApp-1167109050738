import 'package:flutter/material.dart';

class ProductColor {
  final String name;
  final Color color;

  const ProductColor({required this.name, required this.color});
}

class Product {
  final String id;
  final String name;
  final String category; // Men, Women, Kids, Baby
  final double price;
  final double? discountPrice;
  final String? promotionTag;
  final String imageUrl;
  final List<ProductColor> availableColors;
  final List<String> sizes;
  final double rating;
  final int reviewCount;
  final String description;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.discountPrice,
    this.promotionTag,
    required this.imageUrl,
    required this.availableColors,
    required this.sizes,
    required this.rating,
    required this.reviewCount,
    required this.description,
    this.isNew = false,
  });

  bool get isOnSale => discountPrice != null && discountPrice! < price;

  double get effectivePrice => isOnSale ? discountPrice! : price;

  double get savingsPerItem => isOnSale ? (price - discountPrice!) : 0;

  int get discountPercent {
    if (!isOnSale || price <= 0) return 0;
    return (((price - discountPrice!) / price) * 100).round();
  }
}

class CartItem {
  final Product product;
  final ProductColor selectedColor;
  final String selectedSize;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedColor,
    required this.selectedSize,
    this.quantity = 1,
  });

  String get key => '${product.id}_${selectedColor.name}_$selectedSize';

  double get lineOriginalTotal => product.price * quantity;

  double get lineTotal => product.effectivePrice * quantity;

  double get lineSavings => product.savingsPerItem * quantity;
}

class PromoBanner {
  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final String ctaText;
  final String targetCategory;
  final Color backgroundColor;
  final Color textColor;
  final String imageUrl;

  const PromoBanner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.ctaText,
    required this.targetCategory,
    required this.backgroundColor,
    required this.textColor,
    required this.imageUrl,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String timeAgo;
  bool isUnread;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    this.isUnread = true,
  });
}
