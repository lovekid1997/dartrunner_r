// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'codecs.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$codecRoute];

RouteBase get $codecRoute => GoRouteData.$route(
  path: '/codec/:id/:color/:text',
  hasOverriddenOnExit: false,
  factory: $CodecRoute._fromState,
);

mixin $CodecRoute on GoRouteData {
  static CodecRoute _fromState(GoRouterState state) => CodecRoute(
    id: int.parse(decode(state.pathParameters['id']!)),
    color: _$ColorEnumMap._$fromName(decode(state.pathParameters['color']!))!,
    text: decode(state.pathParameters['text']!),
    number: _$convertMapValue(
      'number',
      state.uri.queryParameters,
      double.tryParse,
    ),
    withDefault: decode(state.uri.queryParameters['with-default'] ?? 'x'),
    flag:
        _$convertMapValue('flag', state.uri.queryParameters, _$boolConverter) ??
        true,
    colors:
        state.uri.queryParametersAll['colors']
            ?.map((e) => _$ColorEnumMap._$fromName(decode(e)))
            .cast<Color>()
            .toList() ??
        const [],
    names:
        state.uri.queryParametersAll['names']?.map((e) => e).toSet() ??
        const {},
    other:
        _$convertMapValue(
          'other',
          state.uri.queryParameters,
          _$ColorEnumMap._$fromName,
        ) ??
        Color.red,
  );

  CodecRoute get _self => this as CodecRoute;

  @override
  String get location => GoRouteData.$location(
    '/codec/${Uri.encodeComponent(encode(_self.id.toString()))}/${Uri.encodeComponent(encode(_$ColorEnumMap[_self.color])!)}/${Uri.encodeComponent(encode(_self.text))}',
    queryParams: {
      if (_self.number != null) 'number': encode(_self.number!.toString()),
      if (_self.withDefault != 'x') 'with-default': encode(_self.withDefault),
      if (_self.flag != true) 'flag': encode(_self.flag.toString()),
      if (!_$iterablesEqual(_self.colors, const []))
        'colors': _self.colors.map((e) => encode(_$ColorEnumMap[e])).toList(),
      'names': _self.names.map((e) => encode(e)).toList(),
      if (_self.other != Color.red)
        'other': encode(_$ColorEnumMap[_self.other]),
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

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
