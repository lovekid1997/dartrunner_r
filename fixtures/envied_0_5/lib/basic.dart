import 'package:envied/envied.dart';

part 'basic.g.dart';

@Envied(path: 'fixture.env')
abstract class Basic {
  @EnviedField()
  static const String text = _Basic.text;
  @EnviedField()
  static const String exported = _Basic.exported;
  @EnviedField()
  static const String hash = _Basic.hash;
  @EnviedField(varName: 'single')
  static const String renamed = _Basic.renamed;
  @EnviedField()
  static const String empty = _Basic.empty;
  @EnviedField()
  static const String interpolated = _Basic.interpolated;
  @EnviedField()
  static const String backslash = _Basic.backslash;
  @EnviedField()
  static const String unicode = _Basic.unicode;
  @EnviedField()
  static const int number = _Basic.number;
  @EnviedField()
  static const int negative = _Basic.negative;
  @EnviedField()
  static const int hex = _Basic.hex;
  @EnviedField()
  static const double decimal = _Basic.decimal;
  @EnviedField()
  static const double exponent = _Basic.exponent;
  @EnviedField()
  static const double whole = _Basic.whole;
  @EnviedField(varName: 'whole')
  static const num wholeNum = _Basic.wholeNum;
  @EnviedField(varName: 'decimal')
  static const num decimalNum = _Basic.decimalNum;
  @EnviedField()
  static const bool yes = _Basic.yes;
  @EnviedField()
  static const bool? no = _Basic.no;
  @EnviedField(varName: 'text')
  static const dynamic anything = _Basic.anything;
  @EnviedField(varName: 'DRR_FIXTURE_VAR')
  static const String fromSystem = _Basic.fromSystem;
  @EnviedField(defaultValue: 'fall back')
  static const String missingText = _Basic.missingText;
  @EnviedField(defaultValue: 12)
  static const int missingNumber = _Basic.missingNumber;
  @EnviedField(defaultValue: true)
  static const bool missingBool = _Basic.missingBool;
  @EnviedField()
  static const String quoteInside = _Basic.quoteInside;
  @EnviedField()
  static const String unclosed = _Basic.unclosed;
  @EnviedField()
  static const String escaped = _Basic.escaped;
  @EnviedField(optional: true)
  static const String? missing = _Basic.missing;
  @EnviedField(varName: 'number', optional: true)
  static const int? optionalNumber = _Basic.optionalNumber;
}

@Envied(path: 'fixture.env', obfuscate: true)
abstract class Secure {
  @EnviedField()
  static final String text = _Secure.text;
  @EnviedField()
  static final String unicode = _Secure.unicode;
  @EnviedField()
  static final String empty = _Secure.empty;
  @EnviedField()
  static final int number = _Secure.number;
  @EnviedField(varName: 'negative')
  static final int? nullable = _Secure.nullable;
  @EnviedField()
  static final bool yes = _Secure.yes;
  @EnviedField(varName: 'text')
  static final dynamic anything = _Secure.anything;
  @EnviedField(obfuscate: false, varName: 'text')
  static const String visible = _Secure.visible;
}

@Envied(path: 'missing.env', name: 'Renamed')
class NoFile {
  @EnviedField(defaultValue: 'x')
  static const String text = _Renamed.text;
  @EnviedField(defaultValue: 'x', obfuscate: true)
  static final String hidden = _Renamed.hidden;
  static const String notAnnotated = 'x';
}

@Envied(path: 'fixture.env', obfuscate: true, allowOptionalFields: true)
abstract class Optional {
  @EnviedField(varName: 'number')
  static final int? number = _Optional.number;
  @EnviedField()
  static final int? missing = _Optional.missing;
  @EnviedField(varName: 'text')
  static final String? text = _Optional.text;
  @EnviedField(varName: 'yes')
  static final bool? yes = _Optional.yes;
  @EnviedField()
  static final dynamic nothing = _Optional.nothing;
}

/// Only the first annotation counts before 1.0.1.
@Envied(path: 'other.env', name: 'First')
@Envied(path: 'fixture.env', name: 'Second')
abstract class Several {
  @EnviedField()
  static const String text = _First.text;
}

@envied
abstract class ByConstant {}

@Envied(path: 'fixture.env', useConstantCase: true)
abstract class ConstantCase {
  @EnviedField()
  static const String camelName = _ConstantCase.camelName;
}
