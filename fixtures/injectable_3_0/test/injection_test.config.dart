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
import 'package:injectable_3_0_fixtures/small/small.dart' as _i1024;

import 'injection_test.dart' as _i716;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i1024.Small>(() => _i1024.Small());
    gh.lazySingleton<_i1024.Smaller>(() => _i1024.Smaller(gh<_i1024.Small>()));
    gh.factory<_i716.Fake>(
      () => _i716.Fake(
        gh<_i1024.Small>(),
        gh<_i716.Fake2>(),
        gh<_i1024.Smaller>(),
      ),
    );
    gh.factory<_i716.Fake2>(() => _i716.Fake2());
    return this;
  }
}
