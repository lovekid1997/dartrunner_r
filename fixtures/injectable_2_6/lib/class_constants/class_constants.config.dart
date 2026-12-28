// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:injectable_2_6_fixtures/class_constants/class_constants.dart'
    as _i356;
import 'package:injectable_2_6_fixtures/micro_package.module.dart' as _i686;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    await _i686.Injectable26FixturesPackageModule().init(gh);
    final names = _$Names();
    gh.factory<_i526.Named>(() => names.first);
    gh.factory<_i526.LazySingleton>(() => names.lazy);
    gh.lazySingleton<_i356.Service>(() => names.service());
    gh.factory<String>(
      () => names.a,
      instanceName: 'first',
    );
    gh.factory<_i356.User>(
        () => _i356.User.create(gh<String>(instanceName: 'first')));
    return this;
  }
}

class _$Names extends _i356.Names {}
