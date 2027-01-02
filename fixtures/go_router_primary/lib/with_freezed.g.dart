// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'with_freezed.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$searchRoute];

RouteBase get $searchRoute => GoRouteData.$route(
  path: '/search',
  hasOverriddenOnExit: false,
  factory: $SearchRoute._fromState,
);

mixin $SearchRoute on GoRouteData {
  static SearchRoute _fromState(GoRouterState state) => SearchRoute(
    search: (String json0) {
      return Search.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }(state.uri.queryParameters['search']!),
    others:
        state.uri.queryParametersAll['others']
            ?.map((String json0) {
              return Search.fromJson(jsonDecode(json0) as Map<String, dynamic>);
            })
            .cast<Search>()
            .toList() ??
        const [],
  );

  SearchRoute get _self => this as SearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/search',
    queryParams: {
      'search': jsonEncode(_self.search.toJson()),
      if (!_$iterablesEqual(_self.others, const []))
        'others': _self.others.map((e) => jsonEncode(e.toJson())).toList(),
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

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Search _$SearchFromJson(Map<String, dynamic> json) => _Search(
  text: json['text'] as String,
  page: (json['page'] as num?)?.toInt(),
);

Map<String, dynamic> _$SearchToJson(_Search instance) => <String, dynamic>{
  'text': instance.text,
  'page': instance.page,
};
