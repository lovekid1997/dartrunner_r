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

import 'env.dart' as _i657;

const String _dev = 'dev';
const String _prod = 'prod';
const String _test = 'test';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i657.Base>(() => _i657.Base());
    gh.factory<_i657.Names>(
      () => _i657.Names(gh<Set<String>>(instanceName: '__environments__')),
    );
    gh.factory<_i657.Clock>(
      () => _i657.DevClock(gh<_i657.Base>()),
      registerFor: {_dev},
    );
    gh.factory<_i657.Clock>(
      () => _i657.ProdClock(),
      registerFor: {_prod, _test},
    );
    gh.factory<_i657.Store>(() => _i657.ProdStore(), registerFor: {_prod});
    gh.factory<_i657.Store>(
      () => _i657.DevStore(gh<_i657.Clock>()),
      registerFor: {_dev},
    );
    gh.factory<_i657.Both>(
      () => _i657.Both(gh<_i657.Store>(), gh<_i657.Clock>()),
      registerFor: {_dev, _prod},
    );
    gh.factory<_i657.NoEnvironment>(
      () => _i657.NoEnvironment(gh<_i657.Store>(), gh<_i657.Both>()),
    );
    return this;
  }
}
