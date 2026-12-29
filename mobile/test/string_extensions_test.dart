import 'package:flutter_test/flutter_test.dart';
import 'package:careerai_mobile/core/extensions/string_extensions.dart';

void main() {
  group('CareerStringExtensions - Blank & Fallback Tests', () {
    test('isBlank and isNotBlank evaluate empty and whitespace strings', () {
      expect(''.isBlank, isTrue);
      expect('   \t\n  '.isBlank, isTrue);
      expect('Flutter'.isBlank, isFalse);

      expect(''.isNotBlank, isFalse);
      expect('   '.isNotBlank, isFalse);
      expect('CareerAI'.isNotBlank, isTrue);
    });

    test('nullIfBlank and orDefault return expected fallbacks', () {
      expect(''.nullIfBlank, isNull);
      expect('   '.nullIfBlank, isNull);
      expect('Ready'.nullIfBlank, 'Ready');

      expect(''.orDefault('Fallback'), 'Fallback');
      expect('   '.orDefault('Fallback'), 'Fallback');
      expect('Value'.orDefault('Fallback'), 'Value');
    });

    test('nullable string extensions handle null safely', () {
      const String? nullStr = null;
      const String? blankStr = '   ';
      const String? validStr = 'Dart';

      expect(nullStr.isNullOrBlank, isTrue);
      expect(blankStr.isNullOrBlank, isTrue);
      expect(validStr.isNullOrBlank, isFalse);

      expect(nullStr.isNotNullOrBlank, isFalse);
      expect(validStr.isNotNullOrBlank, isTrue);

      expect(nullStr.valueOr('Default'), 'Default');
      expect(blankStr.valueOr('Default'), 'Default');
      expect(validStr.valueOr('Default'), 'Dart');
    });
  });

  group('CareerStringExtensions - Casing & Formatting Tests', () {
    test('capitalizeFirst capitalizes only the first letter', () {
      expect(''.capitalizeFirst, '');
      expect('f'.capitalizeFirst, 'F');
      expect('flutter'.capitalizeFirst, 'Flutter');
      expect('careerAI'.capitalizeFirst, 'CareerAI');
    });

    test('toTitleCase converts multi-word strings cleanly', () {
      expect(''.toTitleCase, '');
      expect('   '.toTitleCase, '');
      expect('senior flutter developer'.toTitleCase, 'Senior Flutter Developer');
      expect('  AI   CAREER   APP  '.toTitleCase, 'Ai Career App');
    });

    test('toSnakeCase and toKebabCase transform identifiers', () {
      expect('FlutterMobileApp'.toSnakeCase, 'flutter_mobile_app');
      expect('Senior Flutter Developer!'.toSnakeCase, 'senior_flutter_developer');
      expect('Career AI - Mobile'.toSnakeCase, 'career_ai_mobile');
      expect(''.toSnakeCase, '');

      expect('FlutterMobileApp'.toKebabCase, 'flutter-mobile-app');
      expect('Mock Interview Prep'.toKebabCase, 'mock-interview-prep');
    });

    test('toCamelCase converts separated phrases into camelCase', () {
      expect('senior_flutter_dev'.toCamelCase, 'seniorFlutterDev');
      expect('mock-interview-prep'.toCamelCase, 'mockInterviewPrep');
      expect('Career AI App'.toCamelCase, 'careerAiApp');
      expect('   '.toCamelCase, '');
    });

    test('removeExtraSpaces, digitsOnly, and wordCount parse text accurately', () {
      expect('  Hello    world \t Dart  '.removeExtraSpaces, 'Hello world Dart');
      expect('+1 (555) 123-4567'.digitsOnly, '15551234567');
      expect('no digits'.digitsOnly, '');

      expect(''.wordCount, 0);
      expect('   '.wordCount, 0);
      expect('Flutter'.wordCount, 1);
      expect('Build clean Flutter apps fast'.wordCount, 5);
    });
  });

  group('CareerStringExtensions - Truncation, Initials & Validation Tests', () {
    test('truncateWithEllipsis trims strings beyond maxLength', () {
      expect('Flutter'.truncateWithEllipsis(0), '');
      expect('Flutter'.truncateWithEllipsis(10), 'Flutter');
      expect('Flutter Developer'.truncateWithEllipsis(10), 'Flutter...');
      expect('Flutter'.truncateWithEllipsis(3), 'Flu');
      expect('CareerAI Mobile'.truncateWithEllipsis(10, ellipsis: '~'), 'CareerAI ~');
    });

    test('nameInitials generates up to two uppercase letters', () {
      expect(''.nameInitials, 'U');
      expect('   '.nameInitials, 'U');
      expect('X'.nameInitials, 'X');
      expect('Alex'.nameInitials, 'AL');
      expect('Alex Chen'.nameInitials, 'AC');
      expect('Sandeep Kumar Sisodiya'.nameInitials, 'SK');
    });

    test('containsIgnoreCase and equalsIgnoreCase ignore letter case', () {
      expect('CareerAI Mobile'.containsIgnoreCase('careerai'), isTrue);
      expect('CareerAI Mobile'.containsIgnoreCase('python'), isFalse);
      expect('Flutter'.equalsIgnoreCase('FLUTTER'), isTrue);
      expect('Flutter'.equalsIgnoreCase('Dart'), isFalse);
    });

    test('isValidEmailFormat and isValidUrlFormat check basic structure', () {
      expect('alex@axiouslabs.ai'.isValidEmailFormat, isTrue);
      expect('user.name+tag@sub.domain.org'.isValidEmailFormat, isTrue);
      expect('invalid-email'.isValidEmailFormat, isFalse);
      expect(''.isValidEmailFormat, isFalse);

      expect('https://github.com/Axious-Labs/CareerAI'.isValidUrlFormat, isTrue);
      expect('flutter.dev'.isValidUrlFormat, isTrue);
      expect('not a url'.isValidUrlFormat, isFalse);
      expect(''.isValidUrlFormat, isFalse);
    });

    test('maskMiddle hides middle characters while preserving edges', () {
      expect('1234567890'.maskMiddle(), '12******90');
      expect('abcd'.maskMiddle(), 'abcd');
      expect(
        'secretToken'.maskMiddle(visiblePrefix: 3, visibleSuffix: 2, maskChar: '#'),
        'sec######en',
      );
    });

    test('ensurePrefix, ensureSuffix, and splitCsvItems work cleanly', () {
      expect('jobs'.ensurePrefix('/'), '/jobs');
      expect('/jobs'.ensurePrefix('/'), '/jobs');
      expect('career'.ensureSuffix('/'), 'career/');
      expect('career/'.ensureSuffix('/'), 'career/');

      expect(
        'Flutter, Dart,  Riverpod , , Dio'.splitCsvItems,
        ['Flutter', 'Dart', 'Riverpod', 'Dio'],
      );
      expect('   '.splitCsvItems, isEmpty);
    });
  });
}

