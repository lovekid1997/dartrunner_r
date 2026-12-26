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
import 'package:injectable_3_0_fixtures/cache/cached.dart' as _i776;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryCached<_i776.Cached>(() => _i776.Cached());
    gh.factoryCachedAsync<_i776.CachedLater>(() => _i776.CachedLater.create());
    gh.factory<_i776.NotCached>(() => _i776.NotCached());
    gh.factoryCachedParamAsync<_i776.CachedParamLater, int?, dynamic>(
      (id, _) async =>
          _i776.CachedParamLater(await getAsync<_i776.CachedLater>(), id),
    );
    gh.lazySingleton<_i776.Shared>(
      () => _i776.Two(gh<_i776.Cached>()),
      instanceName: 'Two',
    );
    gh.factoryCachedParam<_i776.CachedParam, int, String?>(
      (id, name) => _i776.CachedParam(gh<_i776.Cached>(), id: id, name: name),
    );
    gh.lazySingleton<_i776.Shared>(() => _i776.One(), instanceName: 'one');
    gh.factoryParam<_i776.NamedParam, int, List<_i776.Cached>?>(
      (a, list) => _i776.NamedParam(a: a, list: list),
      instanceName: 'param',
    );
    return this;
  }

  _i776.Cached get cached => get<_i776.Cached>();

  Future<_i776.CachedLater> get cachedLater => getAsync<_i776.CachedLater>();

  _i776.NotCached get notCached => get<_i776.NotCached>();

  Future<_i776.CachedParamLater> cachedParamLater({int? id}) =>
      getAsync<_i776.CachedParamLater>(param1: id);

  _i776.Two two({String? instanceName}) =>
      get<_i776.Two>(instanceName: instanceName);

  _i776.CachedParam cachedParam({required int id, String? name}) =>
      get<_i776.CachedParam>(param1: id, param2: name);

  _i776.One one({String? instanceName}) =>
      get<_i776.One>(instanceName: instanceName);

  _i776.NamedParam namedParam({
    String? instanceName,
    int a,
    List<_i776.Cached>? list,
  }) => get<_i776.NamedParam>(
    instanceName: instanceName,
    param1: a,
    param2: list,
  );
}
