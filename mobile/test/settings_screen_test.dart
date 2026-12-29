import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/settings/presentation/settings_screen.dart';

void main() {
  group('SettingsScreen Widget Tests', () {
    testWidgets('SettingsScreen renders sections, defaults, and reset action', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: SettingsScreen(),
          ),
        ),
      );

      await tester.pump();

      expect(find.text('Settings & Preferences'), findsOneWidget);
      expect(find.text('Reset'), findsOneWidget);
      expect(find.text('CareerAI Mobile v1.0.0'), findsOneWidget);
      expect(find.text('Appearance & Experience'), findsOneWidget);
      expect(find.text('Theme Mode'), findsOneWidget);
      expect(find.text('Dark (Default)'), findsOneWidget);
      expect(find.text('Compact Cards'), findsOneWidget);
    });

    testWidgets('SettingsScreen updates theme label when tapped', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: SettingsScreen(),
          ),
        ),
      );

      await tester.pump();

      await tester.tap(find.text('Theme Mode'));
      await tester.pump();

      expect(find.text('Follow System'), findsOneWidget);
    });

    testWidgets('SettingsScreen opens reset confirmation dialog', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: SettingsScreen(),
          ),
        ),
      );

      await tester.pump();

      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();

      expect(find.text('Reset Settings'), findsOneWidget);
      expect(
        find.text('Restore all CareerAI preferences back to their default values?'),
        findsOneWidget,
      );

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Reset Settings'), findsNothing);
    });
  });
}
