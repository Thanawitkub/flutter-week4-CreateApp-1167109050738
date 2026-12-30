import 'dart:async';

import 'package:flutter/material.dart';

import '../data/mock_products.dart';
import '../models/product.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import '../widgets/product_image.dart';
import '../widgets/swag_house_logo.dart';
import 'product_detail_screen.dart';

enum _QuickFilter { all, onSale, isNew }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final PageController _bannerController = PageController(
    viewportFraction: 0.92,
  );

  Timer? _bannerTimer;
  int _bannerIndex = 0;
  String _selectedCategory = 'All';
  _QuickFilter _quickFilter = _QuickFilter.all;
  bool _isGridView = true;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_bannerController.hasClients) return;
      final int next = (_bannerIndex + 1) % mockPromoBanners.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Product> _filterProducts(List<Product> all) {
    final String query = _searchQuery.trim().toLowerCase();
    return all.where((Product p) {
      if (_selectedCategory != 'All' && p.category != _selectedCategory) {
        return false;
      }
      if (_quickFilter == _QuickFilter.onSale && !p.isOnSale) {
        return false;
      }
      if (_quickFilter == _QuickFilter.isNew && !p.isNew) {
        return false;
      }
      if (query.isNotEmpty) {
        final bool matchName = p.name.toLowerCase().contains(query);
        final bool matchCategory = p.category.toLowerCase().contains(query);
        final bool matchDesc = p.description.toLowerCase().contains(query);
        if (!matchName && !matchCategory && !matchDesc) return false;
      }
      return true;
    }).toList();
  }

  void _openDetail(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(product: product),
      ),
    );
  }

  void _showNotificationsSheet(AppState appState) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: <Widget>[
                    const Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.charcoal,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        appState.markAllNotificationsRead();
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        'Mark all read',
                        style: TextStyle(
                          color: AppColors.christmasRed,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(),
                ...appState.notifications.map(
                  (AppNotification n) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: n.isUnread
                            ? AppColors.redTint
                            : AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.local_offer_outlined,
                        color: n.isUnread
                            ? AppColors.christmasRed
                            : AppColors.mediumGrey,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      n.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    subtitle: Text(
                      n.message,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.darkGrey,
                      ),
                    ),
                    trailing: Text(
                      n.timeAgo,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.mediumGrey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final List<Product> filtered = _filterProducts(appState.products);
    final int cartCount = appState.cartItemCount;
    final int unreadCount = appState.unreadNotificationCount;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const Row(
          children: <Widget>[
            SwagHouseLogo(size: 36),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'SWAG HOUSE',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.3,
                    color: AppColors.charcoal,
                    height: 1.05,
                  ),
                ),
                Text(
                  'CLOTHING CO.',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                    color: AppColors.pineGreen,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _showNotificationsSheet(appState),
            icon: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const Icon(Icons.notifications_outlined, size: 25),
                if (unreadCount > 0)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        color: AppColors.christmasRed,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: IconButton(
              tooltip: 'Shopping Cart',
              onPressed: () => appState.setTab(3),
              icon: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  const Icon(Icons.shopping_cart_outlined, size: 25),
                  if (cartCount > 0)
                    Positioned(
                      top: -5,
                      right: -7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1.5,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 17,
                          minHeight: 17,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.christmasRed,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          cartCount > 99 ? '99+' : '$cartCount',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: <Widget>[
          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: TextField(
                controller: _searchController,
                onChanged: (String value) {
                  setState(() => _searchQuery = value);
                },
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search holiday deals, jackets, hoodies...',
                  hintStyle: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.mediumGrey,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.darkGrey,
                    size: 21,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 19),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surfaceLight,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: AppColors.pineGreen,
                      width: 1.3,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Promo Banner Slider
          SliverToBoxAdapter(
            child: Column(
              children: <Widget>[
                SizedBox(
                  height: 162,
                  child: PageView.builder(
                    controller: _bannerController,
                    itemCount: mockPromoBanners.length,
                    onPageChanged: (int idx) {
                      setState(() => _bannerIndex = idx);
                    },
                    itemBuilder: (BuildContext context, int index) {
                      final PromoBanner banner = mockPromoBanners[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: _PromoBannerCard(
                          banner: banner,
                          onTap: () {
                            setState(() {
                              _selectedCategory = banner.targetCategory;
                              if (banner.id == 'b1') {
                                _quickFilter = _QuickFilter.onSale;
                              } else {
                                _quickFilter = _QuickFilter.all;
                              }
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List<Widget>.generate(
                    mockPromoBanners.length,
                    (int idx) => AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: idx == _bannerIndex ? 20 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: idx == _bannerIndex
                            ? AppColors.christmasRed
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Category Tabs (Horizontal scrollable)
          SliverToBoxAdapter(
            child: SizedBox(
              height: 54,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                itemCount: productCategories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (BuildContext context, int index) {
                  final String category = productCategories[index];
                  final bool isSelected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                    showCheckmark: false,
                    selectedColor: AppColors.pineGreen,
                    backgroundColor: AppColors.surfaceLight,
                    labelStyle: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? AppColors.white : AppColors.charcoal,
                    ),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 0,
                    ),
                  );
                },
              ),
            ),
          ),

          // Sort / Filter Bar + List/Grid Toggle
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 10, 10),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: <Widget>[
                          _QuickFilterChip(
                            label: 'All',
                            selected: _quickFilter == _QuickFilter.all,
                            onTap: () => setState(
                              () => _quickFilter = _QuickFilter.all,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _QuickFilterChip(
                            label: 'On Sale',
                            selected: _quickFilter == _QuickFilter.onSale,
                            highlightRed: true,
                            onTap: () => setState(
                              () => _quickFilter = _QuickFilter.onSale,
                            ),
                          ),
                          const SizedBox(width: 6),
                          _QuickFilterChip(
                            label: 'New',
                            selected: _quickFilter == _QuickFilter.isNew,
                            onTap: () => setState(
                              () => _quickFilter = _QuickFilter.isNew,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '${filtered.length} items',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.mediumGrey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  // Toggle Button: ListView / GridView
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      tooltip: _isGridView
                          ? 'Switch to ListView'
                          : 'Switch to GridView',
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        setState(() => _isGridView = !_isGridView);
                      },
                      icon: Icon(
                        _isGridView
                            ? Icons.view_list_rounded
                            : Icons.grid_view_rounded,
                        color: AppColors.pineGreen,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Empty search/filter state
          if (filtered.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        Icons.search_off_rounded,
                        size: 52,
                        color: AppColors.mediumGrey,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'No products found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Try changing your search keyword or filter.',
                        style: TextStyle(color: AppColors.mediumGrey),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                            _selectedCategory = 'All';
                            _quickFilter = _QuickFilter.all;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.pineGreen,
                          side: const BorderSide(color: AppColors.pineGreen),
                        ),
                        child: const Text('Reset Filters'),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else if (_isGridView)
            // GridView (2 columns, image-focused cards)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                delegate: SliverChildBuilderDelegate((
                  BuildContext context,
                  int index,
                ) {
                  final Product product = filtered[index];
                  return ProductCard(
                    product: product,
                    layout: ProductCardLayout.grid,
                    onTap: () => _openDetail(product),
                  );
                }, childCount: filtered.length),
              ),
            )
          else
            // ListView (1 column with image on left, full details on right)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
              sliver: SliverList.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (BuildContext context, int index) {
                  final Product product = filtered[index];
                  return ProductCard(
                    product: product,
                    layout: ProductCardLayout.list,
                    onTap: () => _openDetail(product),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _QuickFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final bool highlightRed;
  final VoidCallback onTap;

  const _QuickFilterChip({
    required this.label,
    required this.selected,
    this.highlightRed = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color activeBg = highlightRed
        ? AppColors.christmasRed
        : AppColors.pineGreen;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? activeBg : AppColors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected
                ? activeBg
                : (highlightRed
                      ? AppColors.christmasRed.withValues(alpha: 0.45)
                      : AppColors.border),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected
                ? AppColors.white
                : (highlightRed ? AppColors.christmasRed : AppColors.darkGrey),
          ),
        ),
      ),
    );
  }
}

class _PromoBannerCard extends StatelessWidget {
  final PromoBanner banner;
  final VoidCallback onTap;

  const _PromoBannerCard({required this.banner, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isDarkText = banner.textColor == AppColors.charcoal;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: banner.backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: <Widget>[
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: banner.backgroundColor == AppColors.christmasRed
                            ? AppColors.white
                            : (banner.backgroundColor == AppColors.pineGreen
                                  ? AppColors.christmasRed
                                  : AppColors.pineGreen),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        banner.badge,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color:
                              banner.backgroundColor == AppColors.christmasRed
                              ? AppColors.christmasRed
                              : AppColors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      banner.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: banner.textColor,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      banner.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: banner.textColor.withValues(alpha: 0.82),
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          banner.ctaText,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: banner.textColor,
                            decoration: TextDecoration.underline,
                            decorationColor: isDarkText
                                ? AppColors.charcoal
                                : AppColors.white,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 13,
                          color: banner.textColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: SizedBox(
                height: double.infinity,
                child: ProductImage(
                  imageUrl: banner.imageUrl,
                  category: banner.targetCategory,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
