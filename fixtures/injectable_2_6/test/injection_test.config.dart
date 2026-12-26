// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:injectable_2_6_fixtures/small/small.dart' as _i422;

import 'injection_test.dart' as _i716;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String environment,
    _i526.EnvironmentFilter environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i422.Small>(() => _i422.Small());
    gh.lazySingleton<_i422.Smaller>(() => _i422.Smaller(gh<_i422.Small>()));
    gh.factory<_i716.Fake>(() => _i716.Fake(
          gh<_i422.Small>(),
          gh<_i716.Fake2>(),
          gh<_i422.Smaller>(),
        ));
    gh.factory<_i716.Fake2>(() => _i716.Fake2());
    return this;
  }
}
