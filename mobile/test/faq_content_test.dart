import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/help/data/faq_content.dart';
import 'package:careerai_mobile/features/help/models/faq_item_model.dart';

void main() {
  group('FaqContent Data Integrity Tests', () {
    test('all FAQ entries have unique IDs and non-empty content', () {
      final ids = <String>{};
      expect(FaqContent.items.length, 15);

      for (final item in FaqContent.items) {
        expect(ids.add(item.id), isTrue);
        expect(item.question, isNotEmpty);
        expect(item.answer, isNotEmpty);
      }
    });

    test('every FaqCategory has at least one article', () {
      final presentCategories = FaqContent.items.map((item) => item.category).toSet();
      for (final category in FaqCategory.values) {
        expect(presentCategories.contains(category), isTrue);
      }
    });

    test('filter returns matching articles by category and keyword', () {
      final resumeItems = FaqContent.filter(category: FaqCategory.resumeAi);
      expect(resumeItems.length, 2);

      final privacyItems = FaqContent.filter(
        category: FaqCategory.accountAndPrivacy,
        query: 'token',
      );
      expect(privacyItems.length, 1);

      final none = FaqContent.filter(query: 'nonexistent_faq_keyword');
      expect(none, isEmpty);
    });
  });
}
