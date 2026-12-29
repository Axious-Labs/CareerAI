import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/onboarding/data/onboarding_content.dart';
import 'package:careerai_mobile/features/onboarding/presentation/onboarding_screen.dart';
import 'package:careerai_mobile/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';

void main() {
  group('Onboarding Content & Model Tests', () {
    test('OnboardingContent contains four structured slides with highlights', () {
      final slides = OnboardingContent.slides;
      expect(slides.length, 4);

      for (final slide in slides) {
        expect(slide.id, isNotEmpty);
        expect(slide.title, isNotEmpty);
        expect(slide.subtitle, isNotEmpty);
        expect(slide.highlights, isNotEmpty);
      }

      expect(slides.first.title, 'Welcome to CareerAI');
      expect(slides.last.title, 'Track Jobs, Goals & Analytics');
    });
  });

  group('Onboarding Widgets Tests', () {
    testWidgets('OnboardingPageIndicator builds one dot per slide', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: OnboardingPageIndicator(
              count: 4,
              currentIndex: 1,
            ),
          ),
        ),
      );

      expect(find.byType(AnimatedContainer), findsNWidgets(4));
    });

    testWidgets('OnboardingScreen renders first slide and triggers skip callback', (tester) async {
      bool completed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: OnboardingScreen(
            onCompleted: () => completed = true,
          ),
        ),
      );

      expect(find.text('Welcome to CareerAI'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);

      await tester.tap(find.text('Skip'));
      await tester.pump();
      expect(completed, isTrue);
    });

    testWidgets('OnboardingScreen advances through pages to Get Started button', (tester) async {
      bool completed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: OnboardingScreen(
            onCompleted: () => completed = true,
          ),
        ),
      );

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Resume & Skill Gap Intelligence'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Practice Mock Interviews'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Track Jobs, Goals & Analytics'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      await tester.tap(find.text('Get Started'));
      await tester.pump();
      expect(completed, isTrue);
    });
  });
}
