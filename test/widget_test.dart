// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:paila_app/app.dart';
import 'package:paila_app/pages/cart_page.dart';
import 'package:paila_app/pages/dashboard_page.dart';
import 'package:paila_app/pages/profile_page.dart';
import 'package:paila_app/pages/shop_page.dart';

void main() {
  testWidgets('PAILA app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Wait for the 3-second splash screen timer.
    await tester.pump(const Duration(seconds: 3));

    // Finish any remaining screen transitions.
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('Dashboard bottom navigation changes pages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: DashboardPage()),
    );

    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Nike Air Max 90'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.store));
    await tester.pump();

    expect(find.byType(ShopPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pump();

    expect(find.byType(CartPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person));
    await tester.pump();

    expect(find.byType(ProfilePage), findsOneWidget);
  });
}
