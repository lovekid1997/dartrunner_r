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
import 'package:injectable_3_0_fixtures/env/env.dart' as _i643;

const String _dev = 'dev';
const String _prod = 'prod';
const String _test = 'test';

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  gh.factory<_i643.Base>(() => _i643.Base());
  gh.factory<_i643.Names>(
      () => _i643.Names(gh<Set<String>>(instanceName: '__environments__')));
  gh.factory<_i643.Clock>(
    () => _i643.DevClock(gh<_i643.Base>()),
    registerFor: {_dev},
  );
  gh.factory<_i643.Clock>(
    () => _i643.ProdClock(),
    registerFor: {
      _prod,
      _test,
    },
  );
  gh.factory<_i643.Store>(
    () => _i643.ProdStore(),
    registerFor: {_prod},
  );
  gh.factory<_i643.Store>(
    () => _i643.DevStore(gh<_i643.Clock>()),
    registerFor: {_dev},
  );
  gh.factory<_i643.Both>(
    () => _i643.Both(
      gh<_i643.Store>(),
      gh<_i643.Clock>(),
    ),
    registerFor: {
      _dev,
      _prod,
    },
  );
  gh.factory<_i643.NoEnvironment>(() => _i643.NoEnvironment(
        gh<_i643.Store>(),
        gh<_i643.Both>(),
      ));
  return getIt;
}
