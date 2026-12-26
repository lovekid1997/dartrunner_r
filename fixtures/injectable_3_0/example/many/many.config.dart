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

import '/injectable_3_0_fixtures/example/many/many.dart' as _i432;

const String _dev = 'dev';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    this.enableRegisteringMultipleInstancesOfOneType();
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i432.C>(() => _i432.C(), registerFor: {_dev});
    gh.factory<_i432.Plugin>(() => _i432.A());
    gh.factory<_i432.Plugin>(() => _i432.B(gh<_i432.C>()));
    return this;
  }
}
