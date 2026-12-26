// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plain.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/fixture.env
final class _Plain {
  static const String text = 'hello world';

  static const String exported = 'trimmed value';

  static const String hash = 'a';

  static const String hashQuote = 'a';

  static const String single = 'single $text \' quoted';

  static const String doubleQuoted = 'double hello world "x"\nline';

  static const String empty = '';

  static const String emptyQuotes = '""';

  static const String quoteInside = 'a';

  static const String unclosed = '"abc';

  static const String interpolated = 'hello world and /!';

  static const String notInterpolated = r'$text and ${number}/$missing!';

  static const String escaped = r'$text and $5';

  static const String backslash = r'C:\dir';

  static const String equals = 'a=b==c';

  static const String unicode = 'xin chào 🎉';

  static const int number = 42;

  static const int negative = -7;

  static const int big = 9223372036854775807;

  static const int hex = 31;

  static const double decimal = 3.14;

  static const double exponent = 1e+21;

  static const num small = 1e-7;

  static const double wholeDouble = 5;

  static const bool yes = true;

  static const bool no = false;

  static final Uri link = Uri.parse('https://example.com:8080/a?b=c%20d');

  static final DateTime date = DateTime.parse('2024-02-29T10:20:30.5+07:00');

  static final Color color = Color.values.byName('green');

  static const anything = 'hello world';

  static const String constantCaseName = 'constant';

  static const String myHttpUrl2 = 'words';

  static const String SHOUTED_NAME = 'shouted';

  static const int notAnInt = 3.14;

  static const String fromSystem = 'from the system';

  static const String throughFile = 'from the system';

  static const String missingText = 'fall back';

  static const int missingNumber = 12;

  static const double missingDouble = 2.0;

  static const bool missingBool = true;

  static const String? missing = null;
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/fixture.env
final class _Renamed {
  static const String? raw = r'$text and ${number}/$missing!';

  static const int? nothing = null;

  static final Color? color = Color.values.byName('green');

  static const nothingDynamic = null;

  static final Uri? nothingObfuscated = null;
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/missing.env
final class _NoFile {
  static const String text = 'x';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/fixture.env, assets/other.env
final class _First implements Several {
  @override
  final String text = 'hello world';

  @override
  final int number = 42;

  @override
  final Color? color = Color.values.byName('green');
}

final class _Second implements Several {
  @override
  final String text = 'other';

  @override
  final int number = 7;

  @override
  final Color? color = null;
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env
final class _ByConstant {}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/fixture.env
final class _ConstantCase {
  static const String camelName = 'upper';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/fixture.env
final class _ThroughFile {
  static const String system = 'from the system';
}
