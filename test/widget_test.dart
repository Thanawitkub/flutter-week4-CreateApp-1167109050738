import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swag_house_app/main.dart';

void main() {
  testWidgets('SWAG HOUSE app renders home, toggles view, and adds to cart', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SwagHouseApp());
    await tester.pump();

    // Brand and core tabs are visible (app bar + offline image fallbacks)
    expect(find.text('SWAG HOUSE'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Wishlist'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('24 items'), findsOneWidget);

    // Toggle from GridView to ListView
    final Finder toggleBtn = find.byTooltip('Switch to ListView');
    expect(toggleBtn, findsOneWidget);
    await tester.tap(toggleBtn);
    await tester.pump();
    expect(find.byTooltip('Switch to GridView'), findsOneWidget);

    // Search filters products
    await tester.enterText(find.byType(TextField), 'AIRism Cotton Oversized');
    await tester.pump();
    expect(find.text('1 items'), findsOneWidget);

    // Open product detail and add to cart
    final Finder itemTitle = find.text(
      'AIRism Cotton Oversized Crew Neck T-Shirt',
    );
    await tester.ensureVisible(itemTitle);
    await tester.pumpAndSettle();
    await tester.tap(itemTitle);
    await tester.pumpAndSettle();
    expect(find.text('ADD TO CART'), findsOneWidget);

    await tester.tap(find.text('ADD TO CART'));
    await tester.pump();
    expect(find.textContaining('Added 1'), findsOneWidget);
  });
}
