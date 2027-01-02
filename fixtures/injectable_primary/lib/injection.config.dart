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
import 'package:injectable_primary_fixtures/injection.dart' as _i911;
import 'package:injectable_primary_fixtures/services.dart' as _i578;

const String _prod = 'prod';
const String _dev = 'dev';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final externals = _$Externals(this);
    gh.factory<_i578.Empty>(() => _i578.Empty());
    gh.factory<_i578.Empty>(() => externals.named, instanceName: 'n');
    gh.singleton<_i578.Uses>(
      () => _i578.Uses(
        gh<_i578.Empty>(),
        named: gh<_i578.Empty>(instanceName: 'n'),
        count: gh<int>(),
      ),
    );
    gh.factoryParam<_i578.Parameters, int, String?>(
      (a, b) => _i578.Parameters(gh<_i578.Uses>(), a, b: b),
    );
    await gh.factoryAsync<_i578.Config>(
      () => externals.config(gh<_i578.Empty>()),
      preResolve: true,
    );
    gh.factoryAsync<_i578.Made>(() => _i578.Made.make(gh<_i578.Empty>()));
    gh.factory<_i578.Named2>(() => _i578.Named2.make(gh<_i578.Uses>()));
    gh.lazySingleton<_i578.Api>(
      () => _i578.Impl2(gh<_i578.Uses>(), gh<_i578.Empty>()),
      registerFor: {_prod},
      dispose: _i578.close,
    );
    gh.factory<_i578.Box<dynamic>>(() => _i578.Box<dynamic>(gh<T>()));
    gh.factory<_i578.Api>(
      () => _i578.Impl(gh<_i578.Uses>()),
      registerFor: {_dev},
    );
    gh.factory<_i578.Child>(
      () => _i578.Child(gh<_i578.Uses>(), gh<_i578.Empty>()),
      instanceName: 'Child',
    );
    await gh.singletonAsync<_i578.Started>(() {
      final i = _i578.Started(gh<_i578.Child>(instanceName: 'Child'));
      return i.start().then((_) => i);
    }, preResolve: true);
    gh.factory<_i911.Parameters2>(() => externals.p);
    return this;
  }
}

class _$Externals extends _i911.Externals {
  _$Externals(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i911.Parameters2 get p => _i911.Parameters2(_getIt<_i578.Config>());
}
