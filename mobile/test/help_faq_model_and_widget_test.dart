import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/help/models/faq_item_model.dart';
import 'package:careerai_mobile/features/help/presentation/help_center_screen.dart';
import 'package:careerai_mobile/features/help/presentation/widgets/faq_expansion_card.dart';

void main() {
  group('FaqItem Model Tests', () {
    const sample = FaqItem(
      id: 'faq_test',
      question: 'How does ATS scoring work?',
      answer: 'It analyzes resume keywords and formatting.',
      category: FaqCategory.resumeAi,
      keywords: ['pdf', 'ats', 'keywords'],
    );

    test('matchesQuery checks question, answer, category, and keywords', () {
      expect(sample.matchesQuery(''), isTrue);
      expect(sample.matchesQuery('scoring'), isTrue);
      expect(sample.matchesQuery('formatting'), isTrue);
      expect(sample.matchesQuery('resume ai'), isTrue);
      expect(sample.matchesQuery('pdf'), isTrue);
      expect(sample.matchesQuery('unrelated_xyz'), isFalse);
    });

    test('FaqCategory exposes readable labels', () {
      expect(FaqCategory.gettingStarted.label, 'Getting Started');
      expect(FaqCategory.resumeAi.label, 'Resume AI');
      expect(FaqCategory.interviews.label, 'Mock Interviews');
      expect(FaqCategory.jobsAndGoals.label, 'Jobs & Goals');
      expect(FaqCategory.analytics.label, 'Analytics');
      expect(FaqCategory.accountAndPrivacy.label, 'Account & Privacy');
    });
  });

  group('Help Center Widgets Tests', () {
    testWidgets('FaqExpansionCard expands to reveal answer text', (tester) async {
      const item = FaqItem(
        id: 'faq_widget',
        question: 'Can I reset settings?',
        answer: 'Tap Reset in Settings & Preferences.',
        category: FaqCategory.accountAndPrivacy,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FaqExpansionCard(item: item),
          ),
        ),
      );

      expect(find.text('Can I reset settings?'), findsOneWidget);
      expect(find.text('Account & Privacy'), findsOneWidget);

      await tester.tap(find.text('Can I reset settings?'));
      await tester.pumpAndSettle();

      expect(find.text('Tap Reset in Settings & Preferences.'), findsOneWidget);
    });

    testWidgets('HelpCenterScreen filters results via search input and topic chips', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: HelpCenterScreen(),
        ),
      );

      expect(find.text('Help Center & FAQ'), findsOneWidget);
      expect(find.text('All Topics'), findsOneWidget);
      expect(find.text('15 articles found'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'no_matching_query_999');
      await tester.pump();
      expect(find.text('No matching help articles'), findsOneWidget);

      await tester.tap(find.text('Show All Topics'));
      await tester.pump();
      expect(find.text('15 articles found'), findsOneWidget);
    });
  });
}
