import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';
import 'category_screen.dart';
import 'home_screen.dart';
import 'wishlist_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final int currentIndex = appState.currentTabIndex;
    final int cartCount = appState.cartItemCount;
    final int wishCount = appState.wishlistIds.length;

    const List<Widget> screens = <Widget>[
      HomeScreen(),
      CategoryScreen(),
      WishlistScreen(),
      CartScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          height: 66,
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          indicatorColor: AppColors.greenTint,
          selectedIndex: currentIndex,
          onDestinationSelected: appState.setTab,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: <NavigationDestination>[
            const NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.charcoal),
              selectedIcon: Icon(Icons.home, color: AppColors.pineGreen),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.grid_view_outlined, color: AppColors.charcoal),
              selectedIcon: Icon(Icons.grid_view, color: AppColors.pineGreen),
              label: 'Category',
            ),
            NavigationDestination(
              icon: _NavBadgeIcon(
                icon: Icons.favorite_outline,
                count: wishCount,
                color: AppColors.charcoal,
              ),
              selectedIcon: _NavBadgeIcon(
                icon: Icons.favorite,
                count: wishCount,
                color: AppColors.pineGreen,
              ),
              label: 'Wishlist',
            ),
            NavigationDestination(
              icon: _NavBadgeIcon(
                icon: Icons.shopping_cart_outlined,
                count: cartCount,
                color: AppColors.charcoal,
                showCount: true,
              ),
              selectedIcon: _NavBadgeIcon(
                icon: Icons.shopping_cart,
                count: cartCount,
                color: AppColors.pineGreen,
                showCount: true,
              ),
              label: 'Cart',
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBadgeIcon extends StatelessWidget {
  final IconData icon;
  final int count;
  final Color color;
  final bool showCount;

  const _NavBadgeIcon({
    required this.icon,
    required this.count,
    required this.color,
    this.showCount = false,
  });

  @override
  Widget build(BuildContext context) {
    if (count <= 0) {
      return Icon(icon, color: color);
    }

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Icon(icon, color: color),
        Positioned(
          top: -5,
          right: showCount ? -8 : -4,
          child: showCount
              ? Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.christmasRed,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      height: 1,
                    ),
                  ),
                )
              : Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.christmasRed,
                    shape: BoxShape.circle,
                  ),
                ),
        ),
      ],
    );
  }
}
