// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Basic {
  static const String text = 'plain text';

  static const String exported = 'value';

  static const String hash = 'a';

  static const String renamed = 'sin"gle $text';

  static const String empty = '';

  static const String interpolated = 'see plain text and ';

  static const String backslash = 'a\\b';

  static const String unicode = 'ä世😀';

  static const int number = 42;

  static const int negative = -7;

  static const int hex = 31;

  static const double decimal = 2.5;

  static const double exponent = 1e+21;

  static const double whole = 3;

  static const num wholeNum = 3;

  static const num decimalNum = 2.5;

  static const bool yes = true;

  static const bool no = false;

  static const anything = 'plain text';

  static const String fromSystem = 'from the system';

  static const String missingText = 'fall back';

  static const int missingNumber = 12;

  static const bool missingBool = true;

  static const String quoteInside = 'it\'s "x"';

  static const String unclosed = '"open';

  static const String escaped = 'a$text';

  static const String? missing = null;

  static const int? optionalNumber = 42;
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Secure {
  static const List<int> _enviedkeytext = <int>[
    2174938005,
    2331052643,
    272498533,
    4175098791,
    872266835,
    2958318567,
    1808216761,
    2252251308,
    2414149157,
    3829894472,
  ];

  static const List<int> _envieddatatext = <int>[
    2174938085,
    2331052559,
    272498436,
    4175098830,
    872266813,
    2958318535,
    1808216781,
    2252251337,
    2414149213,
    3829894460,
  ];

  static final String text = String.fromCharCodes(List<int>.generate(
    _envieddatatext.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatatext[i] ^ _enviedkeytext[i]));

  static const List<int> _enviedkeyunicode = <int>[
    736982487,
    993049179,
    1545632742,
    2355766597,
  ];

  static const List<int> _envieddataunicode = <int>[
    736982323,
    993064013,
    1545642971,
    2355821381,
  ];

  static final String unicode = String.fromCharCodes(List<int>.generate(
    _envieddataunicode.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddataunicode[i] ^ _enviedkeyunicode[i]));

  static const List<int> _enviedkeyempty = <int>[];

  static const List<int> _envieddataempty = <int>[];

  static final String empty = String.fromCharCodes(List<int>.generate(
    _envieddataempty.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddataempty[i] ^ _enviedkeyempty[i]));

  static final int _enviedkeynumber = 3831266192;

  static final int number = _enviedkeynumber ^ 3831266234;

  static final int _enviedkeynullable = 3097262815;

  static final int nullable = _enviedkeynullable ^ -3097262810;

  static final bool _enviedkeyyes = true;

  static final bool yes = _enviedkeyyes ^ false;

  static const List<int> _enviedkeyanything = <int>[
    3799132114,
    3010666796,
    1703846295,
    300989177,
    3200913465,
    4172073181,
    1595031011,
    1341241254,
    890027509,
    339620774,
  ];

  static const List<int> _envieddataanything = <int>[
    3799132066,
    3010666816,
    1703846390,
    300989072,
    3200913495,
    4172073213,
    1595030935,
    1341241283,
    890027405,
    339620818,
  ];

  static final anything = String.fromCharCodes(List<int>.generate(
    _envieddataanything.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddataanything[i] ^ _enviedkeyanything[i]));

  static const String visible = 'plain text';
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Renamed {
  static const String text = 'x';

  static const List<int> _enviedkeyhidden = <int>[2300216421];

  static const List<int> _envieddatahidden = <int>[2300216349];

  static final String hidden = String.fromCharCodes(List<int>.generate(
    _envieddatahidden.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatahidden[i] ^ _enviedkeyhidden[i]));
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Optional {
  static final int _enviedkeynumber = 614959126;

  static final int? number = _enviedkeynumber ^ 614959164;

  static final int? missing = null;

  static const List<int> _enviedkeytext = <int>[
    1068398827,
    2530401646,
    946401275,
    4094104134,
    2532303567,
    1705311886,
    2917238176,
    2564396874,
    334722338,
    2608592814,
  ];

  static const List<int> _envieddatatext = <int>[
    1068398747,
    2530401538,
    946401178,
    4094104111,
    2532303521,
    1705311918,
    2917238228,
    2564396847,
    334722394,
    2608592858,
  ];

  static final String? text = String.fromCharCodes(List<int>.generate(
    _envieddatatext.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatatext[i] ^ _enviedkeytext[i]));

  static final bool _enviedkeyyes = true;

  static final bool? yes = _enviedkeyyes ^ false;

  static final nothing = null;
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _First {
  static const String text = 'other';
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _ByConstant {}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _ConstantCase {
  static const String camelName = 'upper';
}
