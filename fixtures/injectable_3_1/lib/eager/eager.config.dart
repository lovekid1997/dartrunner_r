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
import 'package:injectable_3_1_fixtures/eager/services.dart' as _i243;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final values = _$Values();
    gh.lazySingleton<_i243.Lazy>(() => _i243.Lazy(gh<_i243.Late>()));
    gh.factory<_i243.Named2>(() => _i243.Named2(), instanceName: 'a');
    gh.lazySingleton<_i243.Middle>(
      () => _i243.Middle(gh<_i243.Leaf>(), gh<_i243.Named2>(instanceName: 'b')),
    );
    gh.lazySingleton<_i243.Leaf>(() => _i243.Leaf());
    gh.factory<_i243.Named2>(() => values.b, instanceName: 'b');
    gh.singleton<_i243.Eager>(() => _i243.Eager(gh<_i243.Middle>()));
    gh.factory<_i243.Slow>(() => values.slow);
    await gh.factoryAsync<_i243.Ready>(
      () => values.ready(gh<_i243.Slow>()),
      preResolve: true,
    );
    gh.factory<_i243.Late>(() => _i243.Late());
    return this;
  }
}

class _$Values extends _i243.Values {}
