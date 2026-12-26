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
import 'package:injectable_3_0_fixtures/dev/services.dart' as _i56;

const String _dev = 'dev';
const String _x = 'x';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i56.Always>(() => _i56.Always());
    gh.factory<_i56.OnlyDev>(() => _i56.OnlyDev(), registerFor: {_dev});
    gh.factory<_i56.X>(
      () => _i56.X(gh<_i56.Always>()),
      registerFor: {_x, _prod},
    );
    return this;
  }
}
