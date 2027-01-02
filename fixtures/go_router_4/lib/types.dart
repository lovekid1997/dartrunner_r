import 'package:go_router/go_router.dart';

part 'types.g.dart';

enum Color { red, darkBlue, _hidden, $odd }

@TypedGoRoute<TypesRoute>(path: '/types', routes: [
  TypedGoRoute<BigIntRoute>(path: 'bigint/:inPath'),
  TypedGoRoute<BigIntOptional>(path: 'optional-bigint/:first/:second'),
  TypedGoRoute<BoolRoute>(path: 'bool/:inPath'),
  TypedGoRoute<BoolOptional>(path: 'optional-bool/:first/:second'),
  TypedGoRoute<DateTimeRoute>(path: 'datetime/:inPath'),
  TypedGoRoute<DateTimeOptional>(path: 'optional-datetime/:first/:second'),
  TypedGoRoute<DoubleRoute>(path: 'double/:inPath'),
  TypedGoRoute<DoubleOptional>(path: 'optional-double/:first/:second'),
  TypedGoRoute<EnumRoute>(path: 'enum/:inPath'),
  TypedGoRoute<EnumOptional>(path: 'optional-enum/:first/:second'),
  TypedGoRoute<IntRoute>(path: 'int/:inPath'),
  TypedGoRoute<IntOptional>(path: 'optional-int/:first/:second'),
  TypedGoRoute<NumRoute>(path: 'num/:inPath'),
  TypedGoRoute<NumOptional>(path: 'optional-num/:first/:second'),
  TypedGoRoute<StringRoute>(path: 'string/:inPath'),
  TypedGoRoute<StringOptional>(path: 'optional-string/:first/:second'),
  TypedGoRoute<UriRoute>(path: 'uri/:inPath'),
  TypedGoRoute<UriOptional>(path: 'optional-uri/:first/:second'),
])
class TypesRoute extends GoRouteData with $TypesRoute {
  const TypesRoute();
}

class BigIntRoute extends GoRouteData with $BigIntRoute {
  const BigIntRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.$extra,
  });

  final BigInt inPath;
  final BigInt inQuery;
  final BigInt? maybeNull;
  final BigInt? $extra;
}

class BigIntOptional extends GoRouteData with $BigIntOptional {
  BigIntOptional(this.second, {this.first});

  final BigInt? first;
  final BigInt second;
}

class BoolRoute extends GoRouteData with $BoolRoute {
  const BoolRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = true,
    this.$extra,
  });

  final bool inPath;
  final bool inQuery;
  final bool? maybeNull;
  final bool withDefault;
  final bool? $extra;
}

class BoolOptional extends GoRouteData with $BoolOptional {
  BoolOptional(this.second, {this.first = true});

  final bool first;
  final bool second;
}

class DateTimeRoute extends GoRouteData with $DateTimeRoute {
  const DateTimeRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.$extra,
  });

  final DateTime inPath;
  final DateTime inQuery;
  final DateTime? maybeNull;
  final DateTime? $extra;
}

class DateTimeOptional extends GoRouteData with $DateTimeOptional {
  DateTimeOptional(this.second, {this.first});

  final DateTime? first;
  final DateTime second;
}

class DoubleRoute extends GoRouteData with $DoubleRoute {
  const DoubleRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = 1.5,
    this.$extra,
  });

  final double inPath;
  final double inQuery;
  final double? maybeNull;
  final double withDefault;
  final double? $extra;
}

class DoubleOptional extends GoRouteData with $DoubleOptional {
  DoubleOptional(this.second, {this.first = 1.5});

  final double first;
  final double second;
}

class EnumRoute extends GoRouteData with $EnumRoute {
  const EnumRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = Color.darkBlue,
    this.$extra,
  });

  final Color inPath;
  final Color inQuery;
  final Color? maybeNull;
  final Color withDefault;
  final Color? $extra;
}

class EnumOptional extends GoRouteData with $EnumOptional {
  EnumOptional(this.second, {this.first = Color.darkBlue});

  final Color first;
  final Color second;
}

class IntRoute extends GoRouteData with $IntRoute {
  const IntRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = -1,
    this.$extra,
  });

  final int inPath;
  final int inQuery;
  final int? maybeNull;
  final int withDefault;
  final int? $extra;
}

class IntOptional extends GoRouteData with $IntOptional {
  IntOptional(this.second, {this.first = -1});

  final int first;
  final int second;
}

class NumRoute extends GoRouteData with $NumRoute {
  const NumRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = 4,
    this.$extra,
  });

  final num inPath;
  final num inQuery;
  final num? maybeNull;
  final num withDefault;
  final num? $extra;
}

class NumOptional extends GoRouteData with $NumOptional {
  NumOptional(this.second, {this.first = 4});

  final num first;
  final num second;
}

class StringRoute extends GoRouteData with $StringRoute {
  const StringRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.withDefault = 'a\'b',
    this.$extra,
  });

  final String inPath;
  final String inQuery;
  final String? maybeNull;
  final String withDefault;
  final String? $extra;
}

class StringOptional extends GoRouteData with $StringOptional {
  StringOptional(this.second, {this.first = 'a\'b'});

  final String first;
  final String second;
}

class UriRoute extends GoRouteData with $UriRoute {
  const UriRoute({
    required this.inPath,
    required this.inQuery,
    this.maybeNull,
    this.$extra,
  });

  final Uri inPath;
  final Uri inQuery;
  final Uri? maybeNull;
  final Uri? $extra;
}

class UriOptional extends GoRouteData with $UriOptional {
  UriOptional(this.second, {this.first});

  final Uri? first;
  final Uri second;
}
