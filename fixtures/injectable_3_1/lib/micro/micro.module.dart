// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:injectable/injectable.dart' as _i526;
import 'package:injectable_3_1_fixtures/micro/services.dart' as _i756;

class Injectable31FixturesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(
    _i526.GetItHelper gh, {
    T Function<T>(T)? constructorCallback,
  }) {
    final ccb = constructorCallback ?? <T>(_) => _;
    gh.factory<_i756.Service>(() => ccb(_i756.Service()));
    gh.singleton<_i756.Single>(() => ccb(_i756.Single(gh<_i756.Service>())));
  }
}
