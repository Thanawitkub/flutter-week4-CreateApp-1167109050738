import 'package:flutter/material.dart';

import '../data/mock_products.dart';
import '../models/product.dart';

class AppState extends ChangeNotifier {
  final List<Product> _products = mockProducts;
  final Set<String> _wishlistIds = <String>{'m01', 'w01', 'w03', 'k02'};
  final List<CartItem> _cartItems = <CartItem>[];
  final List<AppNotification> _notifications = List<AppNotification>.from(
    mockNotifications,
  );

  int _currentTabIndex = 0;

  List<Product> get products => _products;

  Set<String> get wishlistIds => _wishlistIds;

  List<Product> get wishlistProducts =>
      _products.where((Product p) => _wishlistIds.contains(p.id)).toList();

  List<CartItem> get cartItems => List<CartItem>.unmodifiable(_cartItems);

  List<AppNotification> get notifications => _notifications;

  int get unreadNotificationCount =>
      _notifications.where((AppNotification n) => n.isUnread).length;

  int get currentTabIndex => _currentTabIndex;

  int get cartItemCount =>
      _cartItems.fold<int>(0, (int sum, CartItem item) => sum + item.quantity);

  double get cartOriginalSubtotal => _cartItems.fold<double>(
    0,
    (double sum, CartItem item) => sum + item.lineOriginalTotal,
  );

  double get cartTotal => _cartItems.fold<double>(
    0,
    (double sum, CartItem item) => sum + item.lineTotal,
  );

  double get cartTotalSavings => _cartItems.fold<double>(
    0,
    (double sum, CartItem item) => sum + item.lineSavings,
  );

  void setTab(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  void toggleWishlist(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }

  void addToCart({
    required Product product,
    required ProductColor color,
    required String size,
    int quantity = 1,
  }) {
    final String key = '${product.id}_${color.name}_$size';
    final int existingIndex = _cartItems.indexWhere(
      (CartItem item) => item.key == key,
    );
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(
        CartItem(
          product: product,
          selectedColor: color,
          selectedSize: size,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void updateCartQuantity(CartItem item, int delta) {
    final int index = _cartItems.indexWhere((CartItem c) => c.key == item.key);
    if (index < 0) return;
    final int nextQuantity = _cartItems[index].quantity + delta;
    if (nextQuantity <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index].quantity = nextQuantity;
    }
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    _cartItems.removeWhere((CartItem c) => c.key == item.key);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (final AppNotification n in _notifications) {
      n.isUnread = false;
    }
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final AppStateScope? scope = context
        .dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
