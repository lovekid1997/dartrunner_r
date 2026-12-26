import 'package:envied/envied.dart';

import '../color.dart';

part 'plain.g.dart';

@Envied(path: 'assets/fixture.env')
abstract class Plain {
  @EnviedField()
  static const String text = _Plain.text;
  @EnviedField()
  static const String exported = _Plain.exported;
  @EnviedField()
  static const String hash = _Plain.hash;
  @EnviedField()
  static const String hashQuote = _Plain.hashQuote;
  @EnviedField()
  static const String single = _Plain.single;
  @EnviedField(varName: 'double')
  static const String doubleQuoted = _Plain.doubleQuoted;
  @EnviedField()
  static const String empty = _Plain.empty;
  @EnviedField()
  static const String emptyQuotes = _Plain.emptyQuotes;
  @EnviedField()
  static const String quoteInside = _Plain.quoteInside;
  @EnviedField()
  static const String unclosed = _Plain.unclosed;
  @EnviedField()
  static const String interpolated = _Plain.interpolated;
  @EnviedField(varName: 'interpolated', interpolate: false, rawString: true)
  static const String notInterpolated = _Plain.notInterpolated;
  @EnviedField(rawString: true)
  static const String escaped = _Plain.escaped;
  @EnviedField(rawString: true)
  static const String backslash = _Plain.backslash;
  @EnviedField()
  static const String equals = _Plain.equals;
  @EnviedField()
  static const String unicode = _Plain.unicode;
  @EnviedField()
  static const int number = _Plain.number;
  @EnviedField()
  static const int negative = _Plain.negative;
  @EnviedField()
  static const int big = _Plain.big;
  @EnviedField()
  static const int hex = _Plain.hex;
  @EnviedField()
  static const double decimal = _Plain.decimal;
  @EnviedField()
  static const double exponent = _Plain.exponent;
  @EnviedField()
  static const num small = _Plain.small;
  @EnviedField()
  static const double wholeDouble = _Plain.wholeDouble;
  @EnviedField()
  static const bool yes = _Plain.yes;
  @EnviedField()
  static const bool? no = _Plain.no;
  @EnviedField()
  static final Uri link = _Plain.link;
  @EnviedField()
  static final DateTime date = _Plain.date;
  @EnviedField()
  static final Color color = _Plain.color;
  @EnviedField(varName: 'text')
  static const dynamic anything = _Plain.anything;
  @EnviedField(useConstantCase: true)
  static const String constantCaseName = _Plain.constantCaseName;
  @EnviedField(useConstantCase: true)
  static const String myHttpUrl2 = _Plain.myHttpUrl2;
  @EnviedField(useConstantCase: true)
  static const String SHOUTED_NAME = _Plain.SHOUTED_NAME;
  // The generated code does not compile: see QUIRKS.md.
  @EnviedField(varName: 'decimal')
  static const int notAnInt = _Plain.notAnInt;
  @EnviedField(varName: 'DRR_FIXTURE_VAR')
  static const String fromSystem = _Plain.fromSystem;
  @EnviedField(varName: 'systemName', environment: true)
  static const String throughFile = _Plain.throughFile;
  @EnviedField(defaultValue: 'fall back')
  static const String missingText = _Plain.missingText;
  @EnviedField(defaultValue: 12)
  static const int missingNumber = _Plain.missingNumber;
  @EnviedField(defaultValue: 2.0)
  static const double missingDouble = _Plain.missingDouble;
  @EnviedField(defaultValue: true)
  static const bool missingBool = _Plain.missingBool;
  @EnviedField(optional: true)
  static const String? missing = _Plain.missing;
  static const String notAnnotated = 'x';
}

@Envied(
  path: 'assets/fixture.env',
  name: 'Renamed',
  allowOptionalFields: true,
  useConstantCase: true,
  rawStrings: true,
  interpolate: false,
)
final class Options {
  @EnviedField(varName: 'interpolated')
  static const String? raw = _Renamed.raw;
  @EnviedField()
  static const int? nothing = _Renamed.nothing;
  @EnviedField(varName: 'color')
  static final Color? color = _Renamed.color;
  @EnviedField()
  static const dynamic nothingDynamic = _Renamed.nothingDynamic;
  @EnviedField(obfuscate: true)
  static final Uri? nothingObfuscated = _Renamed.nothingObfuscated;
}

@Envied(path: 'assets/missing.env')
abstract class NoFile {
  @EnviedField(defaultValue: 'x')
  static const String text = _NoFile.text;
}

@Envied(path: 'assets/fixture.env', name: 'First')
@Envied(path: 'assets/other.env', name: 'Second')
abstract interface class Several {
  factory Several() => _First();
  @EnviedField()
  abstract final String text;
  @EnviedField()
  abstract final int number;
  @EnviedField(optional: true)
  abstract final Color? color;
}

@envied
abstract class ByConstant {}

@Envied(path: 'assets/fixture.env', useConstantCase: true)
abstract class ConstantCase {
  @EnviedField()
  static const String camelName = _ConstantCase.camelName;
}

@Envied(path: 'assets/fixture.env', environment: true)
abstract class ThroughFile {
  @EnviedField(varName: 'systemName')
  static const String system = _ThroughFile.system;
}
