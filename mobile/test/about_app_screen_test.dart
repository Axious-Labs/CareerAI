import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/help/presentation/about_app_screen.dart';

void main() {
  group('AboutAppScreen Widget Tests', () {
    testWidgets('AboutAppScreen renders release metadata and completed modules', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AboutAppScreen(),
        ),
      );

      expect(find.text('About CareerAI'), findsOneWidget);
      expect(find.text('CareerAI Mobile'), findsOneWidget);
      expect(find.text('Flutter Release Ready'), findsOneWidget);
      expect(find.text('Completed Flutter Modules'), findsOneWidget);
      expect(find.text('Authentication & Onboarding'), findsOneWidget);
      expect(AboutAppScreen.completedModules.length, 8);
    });
  });
}
