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
import 'package:injectable_3_1_fixtures/private/base.dart' as _i995;
import 'package:injectable_3_1_fixtures/private/services.dart' as _i818;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registered = _$Registered();
    gh.factory<_i995.Dep>(() => registered.dep);
    gh.factory<_i995.Other>(() => registered.other);
    gh.factory<_i995.Third>(() => registered.third);
    gh.factory<_i995.Third>(() => registered.named, instanceName: 'x');
    gh.factoryParam<_i818.Params, int, dynamic>(
      (count, _) => _i818.Params(
        gh<_i995.Dep>(),
        count: count,
        third: gh<_i995.Third>(instanceName: 'x'),
      ),
    );
    gh.lazySingleton<_i818.Inherited>(
      () => _i818.Inherited(
        dep: gh<_i995.Dep>(),
        other: gh<_i995.Other>(),
        third: gh<_i995.Third>(),
      ),
    );
    gh.factory<_i818.Own>(
      () => _i818.Own(dep: gh<_i995.Dep>(), other: gh<_i995.Other>()),
    );
    return this;
  }
}

class _$Registered extends _i818.Registered {}
