import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:klembay/main.dart';
import 'package:klembay/services/auth_service.dart';
import 'package:klembay/providers/product_provider.dart';

void main() {
  testWidgets('Klembay app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthService()),
          ChangeNotifierProvider(create: (_) => ProductProvider()),
        ],
        child: const KlembayApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Klembay'), findsWidgets);
    expect(find.byIcon(Icons.gavel_rounded), findsOneWidget);
  });
}