// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

class _Basic {
  static const String text = 'plain text';
  static const String exported = 'value';
  static const String hash = 'a';
  static const String renamed = 'sin"gle';
  static const String empty = '';
  static const String interpolated = 'see plain text and ';
  static const String backslash = 'a\\b';
  static const String unicode = 'ä世😀';
  static const int number = 42;
  static const int negative = -7;
  static const int hex = 31;
  static const double decimal = 2.5;
  static const double exponent = 1e+21;
  static const double whole = 3.0;
  static const num wholeNum = 3;
  static const num decimalNum = 2.5;
  static const bool yes = true;
  static const bool no = false;
  static const anything = 'plain text';
  static const String fromSystem = 'from the system';
  static const String missingText = 'fall back';
  static const int missingNumber = 12;
  static const bool missingBool = true;
  static const bool YES = true;
}

class _Secure {
  static const List<int> _enviedkeytext = [
    1750811817,
    1644685014,
    3392010405,
    1352308632,
    1035669556,
    2449172202,
    4240712243,
    3207104807,
    3089720355,
    3473427769
  ];
  static const List<int> _envieddatatext = [
    1750811865,
    1644684986,
    3392010436,
    1352308721,
    1035669594,
    2449172170,
    4240712263,
    3207104834,
    3089720411,
    3473427789
  ];
  static final String text = String.fromCharCodes(
    List.generate(_envieddatatext.length, (i) => i, growable: false)
        .map((i) => _envieddatatext[i] ^ _enviedkeytext[i])
        .toList(growable: false),
  );
  static const List<int> _enviedkeyunicode = [
    2434693422,
    1738320367,
    850043283,
    1761165751
  ];
  static const List<int> _envieddataunicode = [
    2434693578,
    1738336249,
    850033070,
    1761189815
  ];
  static final String unicode = String.fromCharCodes(
    List.generate(_envieddataunicode.length, (i) => i, growable: false)
        .map((i) => _envieddataunicode[i] ^ _enviedkeyunicode[i])
        .toList(growable: false),
  );
  static const List<int> _enviedkeyempty = [];
  static const List<int> _envieddataempty = [];
  static final String empty = String.fromCharCodes(
    List.generate(_envieddataempty.length, (i) => i, growable: false)
        .map((i) => _envieddataempty[i] ^ _enviedkeyempty[i])
        .toList(growable: false),
  );
  static final int _enviedkeynumber = 2906080255;
  static final int number = _enviedkeynumber ^ 2906080213;
  static final int _enviedkeynullable = 914568478;
  static final int nullable = _enviedkeynullable ^ -914568473;
  static final bool _enviedkeyyes = false;
  static final bool yes = _enviedkeyyes ^ true;
  static const List<int> _enviedkeyanything = [
    1960200973,
    3804413428,
    2148252946,
    1170022657,
    2245160665,
    568183370,
    2812596683,
    294300569,
    3920766245,
    1807588706
  ];
  static const List<int> _envieddataanything = [
    1960201085,
    3804413336,
    2148253043,
    1170022760,
    2245160631,
    568183402,
    2812596671,
    294300668,
    3920766301,
    1807588630
  ];
  static final anything = String.fromCharCodes(
    List.generate(_envieddataanything.length, (i) => i, growable: false)
        .map((i) => _envieddataanything[i] ^ _enviedkeyanything[i])
        .toList(growable: false),
  );
  static const String visible = 'plain text';
}

class _Renamed {
  static const String text = 'x';
  static const List<int> _enviedkeyhidden = [909312361];
  static const List<int> _envieddatahidden = [909312273];
  static final String hidden = String.fromCharCodes(
    List.generate(_envieddatahidden.length, (i) => i, growable: false)
        .map((i) => _envieddatahidden[i] ^ _enviedkeyhidden[i])
        .toList(growable: false),
  );
}
