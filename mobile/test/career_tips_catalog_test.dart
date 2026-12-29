import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/features/career_tips/data/career_tips_catalog.dart';
import 'package:careerai_mobile/features/career_tips/models/career_tip_model.dart';

void main() {
  group('CareerTipsCatalog Data Integrity Tests', () {
    test('all tips have unique IDs and non-empty fields', () {
      final ids = <String>{};
      expect(CareerTipsCatalog.tips.length, greaterThanOrEqualTo(10));

      for (final tip in CareerTipsCatalog.tips) {
        expect(ids.add(tip.id), isTrue);
        expect(tip.title, isNotEmpty);
        expect(tip.summary, isNotEmpty);
        expect(tip.readTimeMinutes, greaterThan(0));
        expect(tip.actionSteps, isNotEmpty);
      }
    });

    test('every TipCategory is represented in the catalog', () {
      final categoriesPresent = CareerTipsCatalog.tips.map((t) => t.category).toSet();
      for (final category in TipCategory.values) {
        expect(categoriesPresent.contains(category), isTrue);
      }
    });

    test('filterTips narrows results by category and search text', () {
      final all = CareerTipsCatalog.filterTips();
      expect(all.length, CareerTipsCatalog.tips.length);

      final flutterTips = CareerTipsCatalog.filterTips(category: TipCategory.flutter);
      expect(flutterTips.isNotEmpty, isTrue);
      expect(flutterTips.every((t) => t.category == TipCategory.flutter), isTrue);

      final atsResults = CareerTipsCatalog.filterTips(query: 'ATS');
      expect(atsResults.isNotEmpty, isTrue);

      final emptyResults = CareerTipsCatalog.filterTips(query: 'zzzz_missing_term');
      expect(emptyResults, isEmpty);
    });

    test('playbooks are well-formed and release checklist is complete', () {
      expect(CareerTipsCatalog.playbooks.length, 2);

      final releasePlaybook = CareerTipsCatalog.playbooks.first;
      expect(releasePlaybook.id, 'pb_flutter_launch');
      expect(releasePlaybook.completionPercent, 100);
    });
  });
}
