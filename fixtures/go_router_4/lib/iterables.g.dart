// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iterables.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$iterablesRoute, $optionalRoute];

RouteBase get $iterablesRoute => GoRouteData.$route(
  path: '/iterables',
  hasOverriddenOnExit: false,
  factory: $IterablesRoute._fromState,
);

mixin $IterablesRoute on GoRouteData {
  static IterablesRoute _fromState(GoRouterState state) => IterablesRoute(
    iterableBigInt: state.uri.queryParametersAll['iterable-big-int']
        ?.map(BigInt.parse)
        .cast<BigInt>(),
    iterableBool: state.uri.queryParametersAll['iterable-bool']
        ?.map(_$boolConverter)
        .cast<bool>(),
    iterableDateTime: state.uri.queryParametersAll['iterable-date-time']
        ?.map(DateTime.parse)
        .cast<DateTime>(),
    iterableDouble: state.uri.queryParametersAll['iterable-double']
        ?.map(double.parse)
        .cast<double>(),
    iterableEnum: state.uri.queryParametersAll['iterable-enum']
        ?.map(_$ColorEnumMap._$fromName)
        .cast<Color>(),
    iterableInt: state.uri.queryParametersAll['iterable-int']
        ?.map(int.parse)
        .cast<int>(),
    iterableNum: state.uri.queryParametersAll['iterable-num']
        ?.map(num.parse)
        .cast<num>(),
    iterableString: state.uri.queryParametersAll['iterable-string']?.map(
      (e) => e,
    ),
    iterableUri: state.uri.queryParametersAll['iterable-uri']
        ?.map(Uri.parse)
        .cast<Uri>(),
    iterableNullInt: state.uri.queryParametersAll['iterable-null-int']?.map(
      int.tryParse,
    ),
    iterableNullEnum: state.uri.queryParametersAll['iterable-null-enum']?.map(
      _$ColorEnumMap._$fromName,
    ),
    iterableNested: state.uri.queryParametersAll['iterable-nested']
        ?.map(_$iterablesEqual)
        .cast<List<int>>(),
    iterableId: state.uri.queryParametersAll['iterable-id']?.map((e) => e),
    iterableOrNull: state.uri.queryParametersAll['iterable-or-null']
        ?.map(int.parse)
        .cast<int>(),
    iterableDefault:
        state.uri.queryParametersAll['iterable-default']
            ?.map(_$ColorEnumMap._$fromName)
            .cast<Color>() ??
        const <Color>[],
    listBigInt:
        state.uri.queryParametersAll['list-big-int']
            ?.map(BigInt.parse)
            .cast<BigInt>()
            .toList() ??
        const [],
    listBool:
        state.uri.queryParametersAll['list-bool']
            ?.map(_$boolConverter)
            .cast<bool>()
            .toList() ??
        const [],
    listDateTime:
        state.uri.queryParametersAll['list-date-time']
            ?.map(DateTime.parse)
            .cast<DateTime>()
            .toList() ??
        const [],
    listDouble:
        state.uri.queryParametersAll['list-double']
            ?.map(double.parse)
            .cast<double>()
            .toList() ??
        const [],
    listEnum:
        state.uri.queryParametersAll['list-enum']
            ?.map(_$ColorEnumMap._$fromName)
            .cast<Color>()
            .toList() ??
        const [],
    listInt:
        state.uri.queryParametersAll['list-int']
            ?.map(int.parse)
            .cast<int>()
            .toList() ??
        const [],
    listNum:
        state.uri.queryParametersAll['list-num']
            ?.map(num.parse)
            .cast<num>()
            .toList() ??
        const [],
    listString:
        state.uri.queryParametersAll['list-string']?.map((e) => e).toList() ??
        const [],
    listUri:
        state.uri.queryParametersAll['list-uri']
            ?.map(Uri.parse)
            .cast<Uri>()
            .toList() ??
        const [],
    listNullInt:
        state.uri.queryParametersAll['list-null-int']
            ?.map(int.tryParse)
            .toList() ??
        const [],
    listNullEnum:
        state.uri.queryParametersAll['list-null-enum']
            ?.map(_$ColorEnumMap._$fromName)
            .toList() ??
        const [],
    listNested:
        state.uri.queryParametersAll['list-nested']
            ?.map(_$iterablesEqual)
            .cast<List<int>>()
            .toList() ??
        const [],
    listId:
        state.uri.queryParametersAll['list-id']?.map((e) => e).toList() ??
        const [],
    listOrNull: state.uri.queryParametersAll['list-or-null']
        ?.map(int.parse)
        .cast<int>()
        .toList(),
    listDefault:
        state.uri.queryParametersAll['list-default']
            ?.map(_$ColorEnumMap._$fromName)
            .cast<Color>()
            .toList() ??
        const <Color>[],
    setBigInt:
        state.uri.queryParametersAll['set-big-int']
            ?.map(BigInt.parse)
            .cast<BigInt>()
            .toSet() ??
        const {},
    setBool:
        state.uri.queryParametersAll['set-bool']
            ?.map(_$boolConverter)
            .cast<bool>()
            .toSet() ??
        const {},
    setDateTime:
        state.uri.queryParametersAll['set-date-time']
            ?.map(DateTime.parse)
            .cast<DateTime>()
            .toSet() ??
        const {},
    setDouble:
        state.uri.queryParametersAll['set-double']
            ?.map(double.parse)
            .cast<double>()
            .toSet() ??
        const {},
    setEnum:
        state.uri.queryParametersAll['set-enum']
            ?.map(_$ColorEnumMap._$fromName)
            .cast<Color>()
            .toSet() ??
        const {},
    setInt:
        state.uri.queryParametersAll['set-int']
            ?.map(int.parse)
            .cast<int>()
            .toSet() ??
        const {},
    setNum:
        state.uri.queryParametersAll['set-num']
            ?.map(num.parse)
            .cast<num>()
            .toSet() ??
        const {},
    setString:
        state.uri.queryParametersAll['set-string']?.map((e) => e).toSet() ??
        const {},
    setUri:
        state.uri.queryParametersAll['set-uri']
            ?.map(Uri.parse)
            .cast<Uri>()
            .toSet() ??
        const {},
    setNullInt:
        state.uri.queryParametersAll['set-null-int']
            ?.map(int.tryParse)
            .toSet() ??
        const {},
    setNullEnum:
        state.uri.queryParametersAll['set-null-enum']
            ?.map(_$ColorEnumMap._$fromName)
            .toSet() ??
        const {},
    setNested:
        state.uri.queryParametersAll['set-nested']
            ?.map(_$iterablesEqual)
            .cast<List<int>>()
            .toSet() ??
        const {},
    setId:
        state.uri.queryParametersAll['set-id']?.map((e) => e).toSet() ??
        const {},
    setOrNull: state.uri.queryParametersAll['set-or-null']
        ?.map(int.parse)
        .cast<int>()
        .toSet(),
    setDefault:
        state.uri.queryParametersAll['set-default']
            ?.map(_$ColorEnumMap._$fromName)
            .cast<Color>()
            .toSet() ??
        const <Color>{},
  );

  IterablesRoute get _self => this as IterablesRoute;

  @override
  String get location => GoRouteData.$location(
    '/iterables',
    queryParams: {
      'iterable-big-int': _self.iterableBigInt
          .map((e) => e.toString())
          .toList(),
      'iterable-bool': _self.iterableBool.map((e) => e.toString()).toList(),
      'iterable-date-time': _self.iterableDateTime
          .map((e) => e.toString())
          .toList(),
      'iterable-double': _self.iterableDouble.map((e) => e.toString()).toList(),
      'iterable-enum': _self.iterableEnum
          .map((e) => _$ColorEnumMap[e])
          .toList(),
      'iterable-int': _self.iterableInt.map((e) => e.toString()).toList(),
      'iterable-num': _self.iterableNum.map((e) => e.toString()).toList(),
      'iterable-string': _self.iterableString.map((e) => e).toList(),
      'iterable-uri': _self.iterableUri.map((e) => e.toString()).toList(),
      'iterable-null-int': _self.iterableNullInt
          .map((e) => e!.toString())
          .toList(),
      'iterable-null-enum': _self.iterableNullEnum
          .map((e) => _$ColorEnumMap[e!])
          .toList(),
      'iterable-nested': _self.iterableNested
          .map((e) => e.map((e) => e.toString()).toList())
          .toList(),
      'iterable-id': _self.iterableId.map((e) => e.toString()).toList(),
      if (_self.iterableOrNull != null)
        'iterable-or-null': _self.iterableOrNull
            ?.map((e) => e.toString())
            .toList(),
      if (!_$iterablesEqual(_self.iterableDefault, const <Color>[]))
        'iterable-default': _self.iterableDefault
            .map((e) => _$ColorEnumMap[e])
            .toList(),
      'list-big-int': _self.listBigInt.map((e) => e.toString()).toList(),
      'list-bool': _self.listBool.map((e) => e.toString()).toList(),
      'list-date-time': _self.listDateTime.map((e) => e.toString()).toList(),
      'list-double': _self.listDouble.map((e) => e.toString()).toList(),
      'list-enum': _self.listEnum.map((e) => _$ColorEnumMap[e]).toList(),
      'list-int': _self.listInt.map((e) => e.toString()).toList(),
      'list-num': _self.listNum.map((e) => e.toString()).toList(),
      'list-string': _self.listString.map((e) => e).toList(),
      'list-uri': _self.listUri.map((e) => e.toString()).toList(),
      'list-null-int': _self.listNullInt.map((e) => e!.toString()).toList(),
      'list-null-enum': _self.listNullEnum
          .map((e) => _$ColorEnumMap[e!])
          .toList(),
      'list-nested': _self.listNested
          .map((e) => e.map((e) => e.toString()).toList())
          .toList(),
      'list-id': _self.listId.map((e) => e.toString()).toList(),
      if (_self.listOrNull != null)
        'list-or-null': _self.listOrNull?.map((e) => e.toString()).toList(),
      if (!_$iterablesEqual(_self.listDefault, const <Color>[]))
        'list-default': _self.listDefault
            .map((e) => _$ColorEnumMap[e])
            .toList(),
      'set-big-int': _self.setBigInt.map((e) => e.toString()).toList(),
      'set-bool': _self.setBool.map((e) => e.toString()).toList(),
      'set-date-time': _self.setDateTime.map((e) => e.toString()).toList(),
      'set-double': _self.setDouble.map((e) => e.toString()).toList(),
      'set-enum': _self.setEnum.map((e) => _$ColorEnumMap[e]).toList(),
      'set-int': _self.setInt.map((e) => e.toString()).toList(),
      'set-num': _self.setNum.map((e) => e.toString()).toList(),
      'set-string': _self.setString.map((e) => e).toList(),
      'set-uri': _self.setUri.map((e) => e.toString()).toList(),
      'set-null-int': _self.setNullInt.map((e) => e!.toString()).toList(),
      'set-null-enum': _self.setNullEnum
          .map((e) => _$ColorEnumMap[e!])
          .toList(),
      'set-nested': _self.setNested
          .map((e) => e.map((e) => e.toString()).toList())
          .toList(),
      'set-id': _self.setId.map((e) => e.toString()).toList(),
      if (_self.setOrNull != null)
        'set-or-null': _self.setOrNull?.map((e) => e.toString()).toList(),
      if (!_$iterablesEqual(_self.setDefault, const <Color>{}))
        'set-default': _self.setDefault.map((e) => _$ColorEnumMap[e]).toList(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$ColorEnumMap = {Color.red: 'red', Color.darkBlue: 'dark-blue'};

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

bool _$iterablesEqual<T>(Iterable<T>? iterable1, Iterable<T>? iterable2) {
  if (identical(iterable1, iterable2)) return true;
  if (iterable1 == null || iterable2 == null) return false;
  final iterator1 = iterable1.iterator;
  final iterator2 = iterable2.iterator;
  while (true) {
    final hasNext1 = iterator1.moveNext();
    final hasNext2 = iterator2.moveNext();
    if (hasNext1 != hasNext2) return false;
    if (!hasNext1) return true;
    if (iterator1.current != iterator2.current) return false;
  }
}

RouteBase get $optionalRoute => GoRouteData.$route(
  path: '/optional',
  hasOverriddenOnExit: false,
  factory: $OptionalRoute._fromState,
);

mixin $OptionalRoute on GoRouteData {
  static OptionalRoute _fromState(GoRouterState state) => OptionalRoute(
    state.uri.queryParametersAll['texts']?.map((e) => e).toList() ??
        const ['a', 'b'],
    state.uri.queryParametersAll['numbers']
        ?.map(num.parse)
        .cast<num>()
        .toList(),
  );

  OptionalRoute get _self => this as OptionalRoute;

  @override
  String get location => GoRouteData.$location(
    '/optional',
    queryParams: {
      if (!_$iterablesEqual(_self.texts, const ['a', 'b']))
        'texts': _self.texts.map((e) => e).toList(),
      if (_self.numbers != null)
        'numbers': _self.numbers?.map((e) => e.toString()).toList(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
