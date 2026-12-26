// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:injectable/injectable.dart' as _i526;
import 'package:injectable_3_0_fixtures/small/small.dart' as _i1024;
import 'package:injectable_3_0_fixtures/src/plain/plain.dart' as _i65;

class Injectable30FixturesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i1024.Small>(() => _i1024.Small());
    gh.factory<_i65.Plain>(() => const _i65.Plain());
    gh.lazySingleton<_i1024.Smaller>(() => _i1024.Smaller(gh<_i1024.Small>()));
    gh.singleton<_i65.PlainUser>(() => _i65.PlainUser(
          gh<_i65.Plain>(),
          other: gh<_i65.Plain>(),
        ));
  }
}
