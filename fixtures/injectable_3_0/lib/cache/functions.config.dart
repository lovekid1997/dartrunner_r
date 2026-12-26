// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../small/small.dart' as _i383;
import 'cached.dart' as _i435;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  gh.factoryCached<_i435.Cached>(() => _i435.Cached());
  gh.factoryCachedAsync<_i435.CachedLater>(() => _i435.CachedLater.create());
  gh.factory<_i435.NotCached>(() => _i435.NotCached());
  gh.factory<_i383.Small>(() => _i383.Small());
  gh.factoryCachedParamAsync<_i435.CachedParamLater, int?, dynamic>(
    (id, _) async =>
        _i435.CachedParamLater(await gh.getAsync<_i435.CachedLater>(), id),
  );
  gh.lazySingleton<_i435.Shared>(
    () => _i435.Two(gh<_i435.Cached>()),
    instanceName: 'Two',
  );
  gh.lazySingleton<_i383.Smaller>(() => _i383.Smaller(gh<_i383.Small>()));
  gh.factoryCachedParam<_i435.CachedParam, int, String?>(
    (id, name) => _i435.CachedParam(gh<_i435.Cached>(), id: id, name: name),
  );
  gh.lazySingleton<_i435.Shared>(() => _i435.One(), instanceName: 'one');
  gh.factoryParam<_i435.NamedParam, int, List<_i435.Cached>?>(
    (a, list) => _i435.NamedParam(a: a, list: list),
    instanceName: 'param',
  );
  return getIt;
}

_i435.Cached get cached => get<_i435.Cached>();
Future<_i435.CachedLater> get cachedLater => getAsync<_i435.CachedLater>();
_i435.NotCached get notCached => get<_i435.NotCached>();
_i383.Small get small => get<_i383.Small>();
Future<_i435.CachedParamLater> cachedParamLater({int? id}) =>
    getAsync<_i435.CachedParamLater>(param1: id);
_i435.Two two({String? instanceName}) =>
    get<_i435.Two>(instanceName: instanceName);
_i383.Smaller get smaller => get<_i383.Smaller>();
_i435.CachedParam cachedParam({required int id, String? name}) =>
    get<_i435.CachedParam>(param1: id, param2: name);
_i435.One one({String? instanceName}) =>
    get<_i435.One>(instanceName: instanceName);
_i435.NamedParam namedParam({
  String? instanceName,
  int a,
  List<_i435.Cached>? list,
}) =>
    get<_i435.NamedParam>(instanceName: instanceName, param1: a, param2: list);
