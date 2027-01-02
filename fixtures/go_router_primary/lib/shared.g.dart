// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$filterRoute];

RouteBase get $filterRoute => GoRouteData.$route(
  path: '/filter',
  hasOverriddenOnExit: false,
  factory: $FilterRoute._fromState,
);

mixin $FilterRoute on GoRouteData {
  static FilterRoute _fromState(GoRouterState state) => FilterRoute(
    filter: _$convertMapValue('filter', state.uri.queryParameters, (
      String json0,
    ) {
      return Filter.fromJson(jsonDecode(json0) as Map<String, dynamic>);
    }),
  );

  FilterRoute get _self => this as FilterRoute;

  @override
  String get location => GoRouteData.$location(
    '/filter',
    queryParams: {
      if (_self.filter != null) 'filter': jsonEncode(_self.filter!.toJson()),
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Filter _$FilterFromJson(Map<String, dynamic> json) =>
    Filter(json['text'] as String);

Map<String, dynamic> _$FilterToJson(Filter instance) => <String, dynamic>{
  'text': instance.text,
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(count)
final countProvider = CountProvider._();

final class CountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  CountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return count(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$countHash() => r'ec2080e0d2d270e850d164b7ce865e46e966a849';
