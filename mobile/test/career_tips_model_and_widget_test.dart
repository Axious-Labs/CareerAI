import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/career_tips/models/career_tip_model.dart';
import 'package:careerai_mobile/features/career_tips/presentation/career_tips_screen.dart';
import 'package:careerai_mobile/features/career_tips/presentation/widgets/career_tip_card.dart';

void main() {
  group('CareerTip & Playbook Model Tests', () {
    test('CareerTip serializes to and from JSON cleanly', () {
      const tip = CareerTip(
        id: 'tip_1',
        title: 'Keep Widgets Small',
        summary: 'Extract subtrees into StatelessWidgets.',
        category: TipCategory.flutter,
        level: TipLevel.beginner,
        readTimeMinutes: 2,
        actionSteps: ['Use const constructors'],
      );

      final json = tip.toJson();
      final parsed = CareerTip.fromJson(json);

      expect(parsed.id, 'tip_1');
      expect(parsed.title, 'Keep Widgets Small');
      expect(parsed.category, TipCategory.flutter);
      expect(parsed.level, TipLevel.beginner);
      expect(parsed.readTimeMinutes, 2);
      expect(parsed.actionSteps, ['Use const constructors']);
    });

    test('CareerTip.fromJson applies safe defaults for unknown values', () {
      final parsed = CareerTip.fromJson(const {
        'id': 'tip_default',
        'category': 'unknown',
        'level': 'invalid',
      });

      expect(parsed.category, TipCategory.careerGrowth);
      expect(parsed.level, TipLevel.intermediate);
      expect(parsed.readTimeMinutes, 3);
      expect(parsed.actionSteps, isEmpty);
    });

    test('CareerPlaybook calculates completion metrics safely', () {
      const emptyPlaybook = CareerPlaybook(
        id: 'pb_empty',
        title: 'Empty',
        description: 'None',
        category: TipCategory.flutter,
      );

      expect(emptyPlaybook.completedCount, 0);
      expect(emptyPlaybook.completionRatio, 0.0);
      expect(emptyPlaybook.completionPercent, 0);

      const playbook = CareerPlaybook(
        id: 'pb_half',
        title: 'Halfway',
        description: 'Two items',
        category: TipCategory.interviews,
        checklist: [
          CareerChecklistItem(id: 'c1', label: 'One', isCompleted: true),
          CareerChecklistItem(id: 'c2', label: 'Two', isCompleted: false),
        ],
      );

      expect(playbook.completedCount, 1);
      expect(playbook.completionRatio, 0.5);
      expect(playbook.completionPercent, 50);

      final toggled = playbook.checklist.last.copyWith(isCompleted: true);
      expect(toggled.isCompleted, isTrue);
      expect(toggled.label, 'Two');
    });
  });

  group('Career Tips Widgets Tests', () {
    testWidgets('CareerTipCard displays metadata badges and action steps', (tester) async {
      const tip = CareerTip(
        id: 'tip_card_1',
        title: 'Write Offline Widget Tests',
        summary: 'Override providers for deterministic CI tests.',
        category: TipCategory.flutter,
        level: TipLevel.intermediate,
        readTimeMinutes: 4,
        actionSteps: ['Use ProviderScope overrides'],
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CareerTipCard(tip: tip),
          ),
        ),
      );

      expect(find.text('Write Offline Widget Tests'), findsOneWidget);
      expect(find.text('Flutter'), findsOneWidget);
      expect(find.text('Intermediate'), findsOneWidget);
      expect(find.text('4 min read'), findsOneWidget);
      expect(find.text('Use ProviderScope overrides'), findsOneWidget);
    });

    testWidgets('CareerTipsScreen renders guides and handles empty search reset', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: CareerTipsScreen(),
        ),
      );

      expect(find.text('Career Guides & Playbooks'), findsOneWidget);
      expect(find.text('All Guides'), findsOneWidget);
      expect(find.text('Curated Guides'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'no_match_token_xyz');
      await tester.pump();
      expect(find.text('No matching guides'), findsOneWidget);

      await tester.tap(find.text('Reset Filter'));
      await tester.pump();
      expect(find.text('Curated Guides'), findsOneWidget);
    });
  });
}
