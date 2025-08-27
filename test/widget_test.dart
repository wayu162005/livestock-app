// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:farm_application/app.dart';
import 'package:farm_application/providers/auth_provider.dart';
import 'package:farm_application/providers/farm_provider.dart';
import 'package:farm_application/providers/livestock_provider.dart';
import 'package:farm_application/providers/survey_provider.dart';
import 'package:farm_application/providers/marketplace_provider.dart';
import 'package:farm_application/providers/group_provider.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build our app with all providers and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => FarmProvider()),
          ChangeNotifierProvider(create: (_) => LivestockProvider()),
          ChangeNotifierProvider(create: (_) => SurveyProvider()),
          ChangeNotifierProvider(create: (_) => MarketplaceProvider()),
          ChangeNotifierProvider(create: (_) => GroupProvider()),
        ],
        child: const LivestockManagementApp(),
      ),
    );

    // Wait for the app to settle
    await tester.pumpAndSettle();

    // Verify that the app loads successfully
    // You can customize this based on what your app shows initially
    // For example, if your app has a specific text or widget on the home screen
    expect(find.byType(MaterialApp), findsOneWidget);
    
    // Add more specific tests based on your app's initial state
    // For example:
    // expect(find.text('Welcome'), findsOneWidget);
    // expect(find.byType(BottomNavigationBar), findsOneWidget);
  });

  // Example of testing a specific screen or functionality
  testWidgets('Navigation works correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => FarmProvider()),
          ChangeNotifierProvider(create: (_) => LivestockProvider()),
          ChangeNotifierProvider(create: (_) => SurveyProvider()),
          ChangeNotifierProvider(create: (_) => MarketplaceProvider()),
          ChangeNotifierProvider(create: (_) => GroupProvider()),
        ],
        child: const LivestockManagementApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Add your navigation tests here
    // For example, if you have a bottom navigation:
    // await tester.tap(find.byIcon(Icons.favorite));
    // await tester.pumpAndSettle();
    // expect(find.text('Favorites'), findsOneWidget);
  });

  // Test for specific providers if needed
  testWidgets('Providers are accessible', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => FarmProvider()),
          ChangeNotifierProvider(create: (_) => LivestockProvider()),
          ChangeNotifierProvider(create: (_) => SurveyProvider()),
          ChangeNotifierProvider(create: (_) => MarketplaceProvider()),
          ChangeNotifierProvider(create: (_) => GroupProvider()),
        ],
        child: const LivestockManagementApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Test that providers are working
    final BuildContext context = tester.element(find.byType(MaterialApp));
    
    // Check if providers are accessible
    expect(Provider.of<AuthProvider>(context, listen: false), isNotNull);
    expect(Provider.of<FarmProvider>(context, listen: false), isNotNull);
    expect(Provider.of<LivestockProvider>(context, listen: false), isNotNull);
    expect(Provider.of<SurveyProvider>(context, listen: false), isNotNull);
    expect(Provider.of<MarketplaceProvider>(context, listen: false), isNotNull);
    expect(Provider.of<GroupProvider>(context, listen: false), isNotNull);
  });
}