// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'types.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Types {
  static final Uri link = Uri.parse('https://example.com/a?b');

  static final DateTime date = DateTime.parse('2024-01-02T03:04:05Z');

  static final Color color = Color.values.byName('green');

  static const String constantCaseName = 'upper';

  static const Uri? missing = null;
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _SecureTypes {
  static const List<int> _enviedkeylink = <int>[
    3094680571,
    1696123580,
    1447401744,
    1910900102,
    3385751987,
    2486244817,
    2688823779,
    3596552844,
    2097150633,
    2396375004,
    3805833538,
    2415637797,
    172969654,
    547900720,
    3060886661,
    2422714042,
    2785780954,
    330769560,
    647413644,
    984391605,
    1015797662,
    4228106616,
    2994408438,
  ];

  static const List<int> _envieddatalink = <int>[
    3094680467,
    1696123592,
    1447401828,
    1910900214,
    3385752000,
    2486244843,
    2688823756,
    3596552867,
    2097150668,
    2396374948,
    3805833507,
    2415637832,
    172969670,
    547900764,
    3060886752,
    2422714004,
    2785780921,
    330769655,
    647413729,
    984391578,
    1015797759,
    4228106567,
    2994408340,
  ];

  static final Uri link = Uri.parse(String.fromCharCodes(List<int>.generate(
    _envieddatalink.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatalink[i] ^ _enviedkeylink[i])));

  static const List<int> _enviedkeydate = <int>[
    216861326,
    1869462721,
    2027016780,
    1541400626,
    3548577454,
    120451266,
    3977882341,
    1733189812,
    3747245053,
    3900296663,
    3712198866,
    3157725928,
    1273555302,
    3961016433,
    2777614824,
    3071332106,
    2400709581,
    1936101572,
    2451018311,
    1341357952,
  ];

  static const List<int> _envieddatadate = <int>[
    216861372,
    1869462769,
    2027016830,
    1541400582,
    3548577411,
    120451314,
    3977882324,
    1733189785,
    3747245005,
    3900296677,
    3712198790,
    3157725912,
    1273555285,
    3961016395,
    2777614808,
    3071332158,
    2400709623,
    1936101620,
    2451018354,
    1341358042,
  ];

  static final DateTime date =
      DateTime.parse(String.fromCharCodes(List<int>.generate(
    _envieddatadate.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatadate[i] ^ _enviedkeydate[i])));

  static const List<int> _enviedkeycolor = <int>[
    3313423029,
    943632282,
    1578616620,
    1447949022,
    3455467582,
  ];

  static const List<int> _envieddatacolor = <int>[
    3313423058,
    943632360,
    1578616649,
    1447948987,
    3455467600,
  ];

  static final Color? color =
      Color.values.byName(String.fromCharCodes(List<int>.generate(
    _envieddatacolor.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatacolor[i] ^ _enviedkeycolor[i])));

  static const List<int> _enviedkeydecimal = <int>[
    1703219615,
    3167866327,
    2559119069,
    1066730224,
  ];

  static const List<int> _envieddatadecimal = <int>[
    1703219629,
    3167866361,
    2559119080,
    1066730176,
  ];

  static final double decimal =
      double.parse(String.fromCharCodes(List<int>.generate(
    _envieddatadecimal.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatadecimal[i] ^ _enviedkeydecimal[i])));

  static const List<int> _enviedkeywhole = <int>[2798291355];

  static const List<int> _envieddatawhole = <int>[2798291368];

  static final num whole = num.parse(String.fromCharCodes(List<int>.generate(
    _envieddatawhole.length,
    (int i) => i,
    growable: false,
  ).map((int i) => _envieddatawhole[i] ^ _enviedkeywhole[i])));
}

// coverage:ignore-file
// ignore_for_file: type=lint
final class _Raw {
  static const String interpolated = 'see plain text and ';

  static const String escaped = 'a$text';

  static const String notRaw = 'a\\b';
}
