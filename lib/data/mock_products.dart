import 'package:flutter/material.dart';

import '../models/product.dart';

// Reusable color swatches for SWAG HOUSE apparel
const ProductColor _black = ProductColor(
  name: 'Black',
  color: Color(0xFF1A1A1A),
);
const ProductColor _white = ProductColor(
  name: 'White',
  color: Color(0xFFF5F5F5),
);
const ProductColor _navy = ProductColor(name: 'Navy', color: Color(0xFF1E2D4C));
const ProductColor _olive = ProductColor(
  name: 'Olive',
  color: Color(0xFF4F5D47),
);
const ProductColor _beige = ProductColor(
  name: 'Beige',
  color: Color(0xFFD8C6AE),
);
const ProductColor _grey = ProductColor(name: 'Gray', color: Color(0xFF8C8E91));
const ProductColor _red = ProductColor(name: 'Red', color: Color(0xFFB81D24));
const ProductColor _skyBlue = ProductColor(
  name: 'Light Blue',
  color: Color(0xFF9EC0DA),
);
const ProductColor _pink = ProductColor(name: 'Pink', color: Color(0xFFE7B8C4));
const ProductColor _cream = ProductColor(
  name: 'Natural',
  color: Color(0xFFEDE6D6),
);
const ProductColor _brown = ProductColor(
  name: 'Dark Brown',
  color: Color(0xFF5A4033),
);
const ProductColor _yellow = ProductColor(
  name: 'Yellow',
  color: Color(0xFFEBC85E),
);
const ProductColor _khaki = ProductColor(
  name: 'Khaki',
  color: Color(0xFFA7987A),
);

const List<String> productCategories = <String>[
  'All',
  'Men',
  'Women',
  'Kids',
  'Baby',
];

final List<PromoBanner> mockPromoBanners = <PromoBanner>[
  const PromoBanner(
    id: 'b1',
    title: 'Christmas Special\nUp to 30% OFF',
    subtitle: 'Festive deals on hoodies, jackets, and everyday streetwear.',
    badge: 'HOLIDAY SALE',
    ctaText: 'Shop Holiday Deals',
    targetCategory: 'All',
    backgroundColor: Color(0xFFD42426),
    textColor: Color(0xFFFFFFFF),
    imageUrl:
        'https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?auto=format&fit=crop&w=900&q=80',
  ),
  const PromoBanner(
    id: 'b2',
    title: 'Pine Green &\nWinter Edit',
    subtitle: 'Cozy layers, knits, and signature essentials for the season.',
    badge: 'WINTER DROP',
    ctaText: 'Explore Collection',
    targetCategory: 'All',
    backgroundColor: Color(0xFF165B33),
    textColor: Color(0xFFFFFFFF),
    imageUrl:
        'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&w=900&q=80',
  ),
  const PromoBanner(
    id: 'b3',
    title: 'Holiday Gift Picks\nfor Her',
    subtitle: 'Soft merino knits, pleated wide pants & versatile layers.',
    badge: 'GIFT GUIDE',
    ctaText: 'Shop Women',
    targetCategory: 'Women',
    backgroundColor: Color(0xFFF6F8F6),
    textColor: Color(0xFF1A1A1A),
    imageUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=900&q=80',
  ),
  const PromoBanner(
    id: 'b4',
    title: 'Kids & Baby\nFestive Comfort',
    subtitle: 'Soft 100% cotton tees, leggings, and cozy holiday outfits.',
    badge: 'FAMILY PICK',
    ctaText: 'Shop Kids',
    targetCategory: 'Kids',
    backgroundColor: Color(0xFF1A1A1A),
    textColor: Color(0xFFFFFFFF),
    imageUrl:
        'https://images.unsplash.com/photo-1503919545889-aef636e10ad4?auto=format&fit=crop&w=900&q=80',
  ),
];

final List<AppNotification> mockNotifications = <AppNotification>[
  AppNotification(
    id: 'n1',
    title: 'Holiday Sale is Live!',
    message: 'Save up to 30% on SWAG HOUSE seasonal favorites & gifts.',
    timeAgo: '15m ago',
    isUnread: true,
  ),
  AppNotification(
    id: 'n2',
    title: 'New Winter Drop Arrived',
    message: 'Pine Green & Snow White essentials now in Men, Women & Kids.',
    timeAgo: '2h ago',
    isUnread: true,
  ),
  AppNotification(
    id: 'n3',
    title: 'Free Holiday Delivery',
    message: 'Enjoy free standard shipping on all orders over ฿1,500.',
    timeAgo: '1d ago',
    isUnread: false,
  ),
];

const List<Product> mockProducts = <Product>[
  // --- MEN (6 items) ---
  Product(
    id: 'm01',
    name: 'AIRism Cotton Oversized Crew Neck T-Shirt',
    category: 'Men',
    price: 590,
    discountPrice: 490,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _black, _olive, _beige, _navy],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.9,
    reviewCount: 1284,
    description:
        'Smooth AIRism lining paired with a crisp cotton outer look. Relaxed oversized silhouette with half sleeves. Fabric: 53% Cotton, 47% Polyester. Care: Machine wash cold.',
  ),
  Product(
    id: 'm02',
    name: 'Ultra Light Down Jacket',
    category: 'Men',
    price: 2490,
    discountPrice: 1990,
    promotionTag: 'Sale',
    imageUrl:
        'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_black, _navy, _olive, _grey],
    sizes: <String>['S', 'M', 'L', 'XL'],
    rating: 4.8,
    reviewCount: 842,
    description:
        'Incredibly warm yet feather-light jacket with durable water-repellent coating. Packs into an included compact pouch. Fabric: 100% Nylon shell, Down fill. Care: Hand wash cold.',
  ),
  Product(
    id: 'm03',
    name: 'Wide Fit Pleated Pants',
    category: 'Men',
    price: 1290,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_black, _beige, _grey, _navy],
    sizes: <String>['S', 'M', 'L', 'XL'],
    rating: 4.8,
    reviewCount: 653,
    description:
        'Refined two-way stretch fabric with clean front pleats and a relaxed wide-tapered fit. Fabric: 67% Polyester, 29% Rayon, 4% Spandex. Care: Machine wash gentle.',
  ),
  Product(
    id: 'm04',
    name: 'HEATTECH Extra Warm Crew Neck Long Sleeve',
    category: 'Men',
    price: 790,
    discountPrice: 590,
    promotionTag: 'Special Price',
    imageUrl:
        'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_black, _grey, _white, _navy],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.7,
    reviewCount: 519,
    description:
        'Brushed lining delivers 1.5x the warmth of regular HEATTECH with bio-warming and anti-static performance. Fabric: 53% Cotton, 42% Acrylic, 5% Spandex. Care: Machine wash cold.',
  ),
  Product(
    id: 'm05',
    name: 'Oxford Slim Fit Long Sleeve Shirt',
    category: 'Men',
    price: 990,
    promotionTag: 'New Arrival',
    isNew: true,
    imageUrl:
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _skyBlue, _navy, _pink],
    sizes: <String>['S', 'M', 'L', 'XL'],
    rating: 4.6,
    reviewCount: 312,
    description:
        'Classic brushed cotton oxford shirt designed with a slightly tailored fit for easy layering or solo wear. Fabric: 100% Cotton. Care: Machine wash warm, tumble dry low.',
  ),
  Product(
    id: 'm06',
    name: 'AIRism UV Protection Full-Zip Hoodie',
    category: 'Men',
    price: 990,
    discountPrice: 790,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_grey, _black, _navy, _olive],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.8,
    reviewCount: 974,
    description:
        'UPF 50+ sun protection combined with quick-drying, cool-touch AIRism mesh. Features thumbholes and zip pockets. Fabric: 75% Polyester, 13% Spandex, 12% Cupro. Care: Machine wash cold.',
  ),

  // --- WOMEN (6 items) ---
  Product(
    id: 'w01',
    name: 'Linen Blend Open Collar Short Sleeve Shirt',
    category: 'Women',
    price: 790,
    discountPrice: 590,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_cream, _beige, _olive, _white, _navy],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.8,
    reviewCount: 742,
    description:
        'Breezy blend combining the natural texture of linen with smooth rayon drape. Relaxed boxy fit. Fabric: 53% Rayon, 33% Linen, 14% Cotton. Care: Machine wash cold, gentle cycle.',
  ),
  Product(
    id: 'w02',
    name: 'UV Protection Pocketable Parka',
    category: 'Women',
    price: 1290,
    promotionTag: 'New Arrival',
    isNew: true,
    imageUrl:
        'https://images.unsplash.com/photo-1548624313-0396c75e4b1a?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _pink, _skyBlue, _black],
    sizes: <String>['XS', 'S', 'M', 'L'],
    rating: 4.7,
    reviewCount: 418,
    description:
        'Ultra-lightweight shell blocks over 90% of UV rays and shrugs off light rain. Folds into a compact pouch. Fabric: 100% Polyester. Care: Hand wash cold.',
  ),
  Product(
    id: 'w03',
    name: 'Pleated Wide Pants (Standard Length)',
    category: 'Women',
    price: 1290,
    discountPrice: 990,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_beige, _black, _brown, _grey],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.9,
    reviewCount: 1506,
    description:
        'High-waisted wide trousers with crisp center creases and an elastic back waistband for all-day elegance. Fabric: 67% Polyester, 29% Rayon, 4% Spandex. Care: Machine wash gentle.',
  ),
  Product(
    id: 'w04',
    name: 'AIRism Bra Sleeveless Top',
    category: 'Women',
    price: 790,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _black, _beige, _pink],
    sizes: <String>['XS', 'S', 'M', 'L'],
    rating: 4.8,
    reviewCount: 889,
    description:
        'Seamless built-in support meets silky cool-touch AIRism fabric with moisture-wicking comfort. Fabric: 71% Nylon, 29% Spandex. Care: Machine wash cold in laundry net.',
  ),
  Product(
    id: 'w05',
    name: 'Merino Crew Neck Cardigan',
    category: 'Women',
    price: 1290,
    discountPrice: 890,
    promotionTag: 'Sale',
    imageUrl:
        'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_red, _navy, _cream, _black],
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
    rating: 4.7,
    reviewCount: 604,
    description:
        '100% Extra Fine Merino wool with a smooth, glossy texture and machine-washable finish. Fabric: 100% Wool. Care: Machine wash cold, dry flat.',
  ),
  Product(
    id: 'w06',
    name: 'Ultra Stretch AIRism Dress',
    category: 'Women',
    price: 990,
    isNew: true,
    promotionTag: 'New Arrival',
    imageUrl:
        'https://images.unsplash.com/photo-1496747611176-843222e1e57c?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_black, _olive, _navy, _beige],
    sizes: <String>['XS', 'S', 'M', 'L'],
    rating: 4.8,
    reviewCount: 377,
    description:
        'Flattering A-line sleeveless dress with 360-degree stretch, side pockets, and quick-dry comfort. Fabric: 77% Nylon, 23% Spandex. Care: Machine wash cold.',
  ),

  // --- KIDS (6 items) ---
  Product(
    id: 'k01',
    name: 'Kids AIRism Cotton Graphic T-Shirt',
    category: 'Kids',
    price: 390,
    discountPrice: 290,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _navy, _yellow, _red],
    sizes: <String>['110', '120', '130', '140', '150'],
    rating: 4.8,
    reviewCount: 412,
    description:
        'Cool, dry AIRism interior with a soft cotton exterior made for active school days and weekend play. Fabric: 70% Cotton, 30% Polyester. Care: Machine wash cold.',
  ),
  Product(
    id: 'k02',
    name: 'Kids Ultra Stretch Easy Shorts',
    category: 'Kids',
    price: 390,
    discountPrice: 290,
    promotionTag: 'Special Price',
    imageUrl:
        'https://images.unsplash.com/photo-1503919545889-aef636e10ad4?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_khaki, _navy, _olive, _black],
    sizes: <String>['110', '120', '130', '140', '150'],
    rating: 4.7,
    reviewCount: 289,
    description:
        'Flexible pull-on shorts with an adjustable inner waist elastic and roomy side pockets. Fabric: 97% Cotton, 3% Spandex. Care: Machine wash warm.',
  ),
  Product(
    id: 'k03',
    name: 'Kids UV Protection Full-Zip Hoodie',
    category: 'Kids',
    price: 790,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1514090458221-65bb69cf63e6?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_skyBlue, _pink, _white, _navy],
    sizes: <String>['110', '120', '130', '140', '150', '160'],
    rating: 4.9,
    reviewCount: 531,
    description:
        'Breathable mesh hoodie blocks UV rays during outdoor play and sports. Zipper chin guard prevents pinching. Fabric: 75% Polyester, 13% Spandex, 12% Cupro. Care: Machine wash cold.',
  ),
  Product(
    id: 'k04',
    name: 'Kids Warm Padded Washable Jacket',
    category: 'Kids',
    price: 1290,
    discountPrice: 990,
    promotionTag: 'Sale',
    imageUrl:
        'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_red, _navy, _olive, _beige],
    sizes: <String>['110', '120', '130', '140', '150'],
    rating: 4.8,
    reviewCount: 226,
    description:
        'Cozy lightweight insulation with water-repellent shell that is completely machine washable. Fabric: 100% Nylon shell, Polyester fill. Care: Machine wash gentle.',
  ),
  Product(
    id: 'k05',
    name: 'Kids Dry-EX Crew Neck Polo Shirt',
    category: 'Kids',
    price: 490,
    isNew: true,
    promotionTag: 'New Arrival',
    imageUrl:
        'https://images.unsplash.com/photo-1471286174890-9c112ffca5b4?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _navy, _skyBlue],
    sizes: <String>['120', '130', '140', '150', '160'],
    rating: 4.6,
    reviewCount: 184,
    description:
        'Ultra-fast drying knit keeps kids comfortable on sunny days. Odor-control finish. Fabric: 100% Polyester. Care: Machine wash cold.',
  ),
  Product(
    id: 'k06',
    name: 'Kids Denim Relaxed Tapered Jeans',
    category: 'Kids',
    price: 790,
    discountPrice: 590,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1519457431-44ccd64a579b?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_navy, _skyBlue, _black],
    sizes: <String>['110', '120', '130', '140', '150'],
    rating: 4.7,
    reviewCount: 305,
    description:
        'Soft stretch denim with an easy ribbed waistband for effortless dressing. Fabric: 84% Cotton, 14% Polyester, 2% Spandex. Care: Machine wash cold inside out.',
  ),

  // --- BABY (6 items) ---
  Product(
    id: 'b01',
    name: 'Baby Cotton Mesh Inner Bodysuit (2-Pack)',
    category: 'Baby',
    price: 390,
    discountPrice: 290,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1522771930-78848d9293e8?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _pink, _skyBlue, _cream],
    sizes: <String>['60', '70', '80', '90'],
    rating: 4.9,
    reviewCount: 1120,
    description:
        'Gentle 100% cotton mesh breathes effortlessly against delicate baby skin. Flat seams prevent irritation. Care: Machine wash gentle in net.',
  ),
  Product(
    id: 'b02',
    name: 'Baby Soft Cotton Cropped Leggings',
    category: 'Baby',
    price: 290,
    promotionTag: 'Best Seller',
    imageUrl:
        'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_beige, _grey, _navy, _pink, _olive],
    sizes: <String>['70', '80', '90', '100', '110'],
    rating: 4.9,
    reviewCount: 876,
    description:
        'Everyday essential leggings with soft elastic and generous room for diapers. Fabric: 96% Cotton, 4% Spandex. Care: Machine wash cold.',
  ),
  Product(
    id: 'b03',
    name: 'Baby Joy of Print Coverall',
    category: 'Baby',
    price: 590,
    discountPrice: 390,
    promotionTag: 'Limited Offer',
    imageUrl:
        'https://images.unsplash.com/photo-1519689680058-324335c77eba?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_cream, _yellow, _skyBlue],
    sizes: <String>['60', '70', '80'],
    rating: 4.8,
    reviewCount: 344,
    description:
        'One-piece cotton interlock coverall featuring color-coded snap buttons for quick diaper changes. Fabric: 100% Cotton. Care: Machine wash cold.',
  ),
  Product(
    id: 'b04',
    name: 'Baby Quilted Pajamas (Long Sleeve)',
    category: 'Baby',
    price: 590,
    isNew: true,
    promotionTag: 'New Arrival',
    imageUrl:
        'https://images.unsplash.com/photo-1544126592-807ade215a0b?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_pink, _skyBlue, _cream],
    sizes: <String>['80', '90', '100', '110'],
    rating: 4.8,
    reviewCount: 215,
    description:
        'Soft cushioned quilted knit locks in gentle warmth with button tabs that keep top and pants together. Fabric: 84% Cotton, 16% Polyester. Care: Machine wash gentle.',
  ),
  Product(
    id: 'b05',
    name: 'Baby AIRism Cotton UV Cardigan',
    category: 'Baby',
    price: 590,
    discountPrice: 450,
    promotionTag: 'Special Price',
    imageUrl:
        'https://images.unsplash.com/photo-1505678261036-a3fcc5e884ee?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _yellow, _pink, _navy],
    sizes: <String>['70', '80', '90', '100'],
    rating: 4.7,
    reviewCount: 198,
    description:
        'Lightweight snap-front cardigan with UPF protection for stroller walks and air-conditioned spaces. Fabric: 68% Cotton, 32% Polyester. Care: Machine wash cold.',
  ),
  Product(
    id: 'b06',
    name: 'Baby Newborn Soft Cotton Crew Neck Tee',
    category: 'Baby',
    price: 290,
    discountPrice: 190,
    promotionTag: 'Sale',
    imageUrl:
        'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?auto=format&fit=crop&w=700&q=80',
    availableColors: <ProductColor>[_white, _yellow, _pink, _beige],
    sizes: <String>['70', '80', '90', '100'],
    rating: 4.8,
    reviewCount: 462,
    description:
        'Breathable combed cotton tee with shoulder snaps for stress-free dressing. Fabric: 100% Cotton. Care: Machine wash cold.',
  ),
];
