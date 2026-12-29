import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/settings/presentation/widgets/settings_info_tile.dart';
import 'package:careerai_mobile/features/settings/presentation/widgets/settings_section_card.dart';
import 'package:careerai_mobile/features/settings/presentation/widgets/settings_toggle_tile.dart';

void main() {
  group('Settings Widgets Tests', () {
    testWidgets('SettingsToggleTile renders title, subtitle, and toggles value', (tester) async {
      bool currentValue = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SettingsToggleTile(
              title: 'Compact Cards',
              subtitle: 'Show denser list items',
              icon: Icons.bolt,
              value: currentValue,
              onChanged: (next) => currentValue = next,
            ),
          ),
        ),
      );

      expect(find.text('Compact Cards'), findsOneWidget);
      expect(find.text('Show denser list items'), findsOneWidget);

      await tester.tap(find.byType(Switch));
      await tester.pump();
      expect(currentValue, isTrue);
    });

    testWidgets('SettingsInfoTile renders value and handles tap', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SettingsInfoTile(
              title: 'Display Currency',
              subtitle: 'Salary benchmarks',
              trailingValue: 'USD',
              icon: Icons.analytics_outlined,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Display Currency'), findsOneWidget);
      expect(find.text('USD'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);

      await tester.tap(find.byType(ListTile));
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('SettingsSectionCard wraps children with header and divider', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SettingsSectionCard(
              title: 'General',
              icon: Icons.settings,
              children: [
                SettingsInfoTile(
                  title: 'Item One',
                  icon: Icons.info_outline,
                ),
                SettingsInfoTile(
                  title: 'Item Two',
                  icon: Icons.code,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('General'), findsOneWidget);
      expect(find.text('Item One'), findsOneWidget);
      expect(find.text('Item Two'), findsOneWidget);
      expect(find.byType(Divider), findsOneWidget);
    });
  });
}

