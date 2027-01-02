import 'package:go_router/go_router.dart';

part 'extension_types.g.dart';

enum Color { red, darkBlue }

@TypedGoRoute<IdsRoute>(path: '/', routes: [
  TypedGoRoute<BigIntIdRoute>(path: 'bigint/:inPath/:orDefault'),
  TypedGoRoute<BoolIdRoute>(path: 'bool/:inPath/:orDefault'),
  TypedGoRoute<DateTimeIdRoute>(path: 'datetime/:inPath/:orDefault'),
  TypedGoRoute<DoubleIdRoute>(path: 'double/:inPath/:orDefault'),
  TypedGoRoute<EnumIdRoute>(path: 'enum/:inPath/:orDefault'),
  TypedGoRoute<IntIdRoute>(path: 'int/:inPath/:orDefault'),
  TypedGoRoute<NumIdRoute>(path: 'num/:inPath/:orDefault'),
  TypedGoRoute<StringIdRoute>(path: 'string/:inPath/:orDefault'),
  TypedGoRoute<UriIdRoute>(path: 'uri/:inPath/:orDefault'),
])
class IdsRoute extends GoRouteData with $IdsRoute {
  const IdsRoute();
}

extension type const BigIntId(BigInt value) {}

class BigIntIdRoute extends GoRouteData with $BigIntIdRoute {
  const BigIntIdRoute({required this.inPath, this.orDefault, required this.inQuery, this.maybeNull});

  final BigIntId inPath;
  final BigIntId? orDefault;
  final BigIntId inQuery;
  final BigIntId? maybeNull;
}

extension type const BoolId(bool value) {}

class BoolIdRoute extends GoRouteData with $BoolIdRoute {
  const BoolIdRoute({required this.inPath, this.orDefault = const BoolId(true), required this.inQuery, this.maybeNull, this.withDefault = const BoolId(true)});

  final BoolId inPath;
  final BoolId orDefault;
  final BoolId inQuery;
  final BoolId? maybeNull;
  final BoolId withDefault;
}

extension type const DateTimeId(DateTime value) {}

class DateTimeIdRoute extends GoRouteData with $DateTimeIdRoute {
  const DateTimeIdRoute({required this.inPath, this.orDefault, required this.inQuery, this.maybeNull});

  final DateTimeId inPath;
  final DateTimeId? orDefault;
  final DateTimeId inQuery;
  final DateTimeId? maybeNull;
}

extension type const DoubleId(double value) {}

class DoubleIdRoute extends GoRouteData with $DoubleIdRoute {
  const DoubleIdRoute({required this.inPath, this.orDefault = const DoubleId(1.5), required this.inQuery, this.maybeNull, this.withDefault = const DoubleId(1.5)});

  final DoubleId inPath;
  final DoubleId orDefault;
  final DoubleId inQuery;
  final DoubleId? maybeNull;
  final DoubleId withDefault;
}

extension type const EnumId(Color value) {}

class EnumIdRoute extends GoRouteData with $EnumIdRoute {
  const EnumIdRoute({required this.inPath, this.orDefault = const EnumId(Color.darkBlue), required this.inQuery, this.maybeNull, this.withDefault = const EnumId(Color.darkBlue)});

  final EnumId inPath;
  final EnumId orDefault;
  final EnumId inQuery;
  final EnumId? maybeNull;
  final EnumId withDefault;
}

extension type const IntId(int value) {}

class IntIdRoute extends GoRouteData with $IntIdRoute {
  const IntIdRoute({required this.inPath, this.orDefault = const IntId(-1), required this.inQuery, this.maybeNull, this.withDefault = const IntId(-1)});

  final IntId inPath;
  final IntId orDefault;
  final IntId inQuery;
  final IntId? maybeNull;
  final IntId withDefault;
}

extension type const NumId(num value) {}

class NumIdRoute extends GoRouteData with $NumIdRoute {
  const NumIdRoute({required this.inPath, this.orDefault = const NumId(4), required this.inQuery, this.maybeNull, this.withDefault = const NumId(4)});

  final NumId inPath;
  final NumId orDefault;
  final NumId inQuery;
  final NumId? maybeNull;
  final NumId withDefault;
}

extension type const StringId(String value) {}

class StringIdRoute extends GoRouteData with $StringIdRoute {
  const StringIdRoute({required this.inPath, this.orDefault = const StringId('a\'b'), required this.inQuery, this.maybeNull, this.withDefault = const StringId('a\'b')});

  final StringId inPath;
  final StringId orDefault;
  final StringId inQuery;
  final StringId? maybeNull;
  final StringId withDefault;
}

extension type const UriId(Uri value) {}

class UriIdRoute extends GoRouteData with $UriIdRoute {
  const UriIdRoute({required this.inPath, this.orDefault, required this.inQuery, this.maybeNull});

  final UriId inPath;
  final UriId? orDefault;
  final UriId inQuery;
  final UriId? maybeNull;
}
