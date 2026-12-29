import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/core/constants/app_colors.dart';
import 'package:careerai_mobile/core/widgets/app_widgets.dart';

void main() {
  group('Core Shared UI Widgets Tests', () {
    testWidgets('AppEmptyState renders text and handles action callback', (tester) async {
      bool actionTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppEmptyState(
              title: 'No Saved Jobs',
              message: 'Bookmark roles to review them here.',
              actionLabel: 'Browse Jobs',
              onAction: () => actionTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('No Saved Jobs'), findsOneWidget);
      expect(find.text('Bookmark roles to review them here.'), findsOneWidget);
      expect(find.text('Browse Jobs'), findsOneWidget);

      await tester.tap(find.text('Browse Jobs'));
      await tester.pump();
      expect(actionTapped, isTrue);
    });

    testWidgets('AppErrorState renders error message and handles retry callback', (tester) async {
      bool retried = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppErrorState(
              message: 'Unable to reach server.',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      expect(find.text('Unable to reach server.'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);

      await tester.tap(find.text('Try Again'));
      await tester.pump();
      expect(retried, isTrue);
    });

    testWidgets('AppLoadingOverlay shows child when idle and overlay when loading', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppLoadingOverlay(
              isLoading: false,
              message: 'Analyzing...',
              child: Text('Main Content'),
            ),
          ),
        ),
      );

      expect(find.text('Main Content'), findsOneWidget);
      expect(find.text('Analyzing...'), findsNothing);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppLoadingOverlay(
              isLoading: true,
              message: 'Analyzing...',
              child: Text('Main Content'),
            ),
          ),
        ),
      );

      expect(find.text('Main Content'), findsOneWidget);
      expect(find.text('Analyzing...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('AppSectionHeader renders title, subtitle, and triggers action', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppSectionHeader(
              title: 'Quick Guides',
              subtitle: 'Curated tips for engineers',
              actionLabel: 'See All',
              onAction: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Quick Guides'), findsOneWidget);
      expect(find.text('Curated tips for engineers'), findsOneWidget);

      await tester.tap(find.text('See All'));
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('AppStatBadge and AppStatusPill display values and icons', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                AppStatBadge(
                  label: 'Readiness',
                  value: '92%',
                  icon: Icons.trending_up,
                  accentColor: AppColors.success,
                ),
                AppStatusPill(
                  label: 'Completed',
                  color: AppColors.success,
                  icon: Icons.check_circle_outline,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Readiness'), findsOneWidget);
      expect(find.text('92%'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.byIcon(Icons.trending_up), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    });

    testWidgets('AppSearchBar invokes onChanged and clear callback', (tester) async {
      final controller = TextEditingController(text: 'Flutter');
      String latestValue = 'Flutter';
      bool cleared = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppSearchBar(
              controller: controller,
              hintText: 'Search items...',
              onChanged: (value) => latestValue = value,
              onClear: () => cleared = true,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.close), findsOneWidget);
      await tester.tap(find.byIcon(Icons.close));
      await tester.pump();

      expect(controller.text, isEmpty);
      expect(latestValue, isEmpty);
      expect(cleared, isTrue);
      controller.dispose();
    });

    testWidgets('AppConfirmationDialog displays buttons and handles confirm/cancel', (tester) async {
      bool confirmed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  confirmed = await AppConfirmationDialog.show(
                    context,
                    title: 'Reset All',
                    message: 'Are you sure?',
                    confirmLabel: 'Yes, Reset',
                    isDestructive: true,
                  );
                },
                child: const Text('Open Dialog'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();

      expect(find.text('Reset All'), findsOneWidget);
      expect(find.text('Are you sure?'), findsOneWidget);

      await tester.tap(find.text('Yes, Reset'));
      await tester.pumpAndSettle();
      expect(confirmed, isTrue);
    });
  });
}

