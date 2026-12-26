// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../a_bloc.dart' as _i961;
import '../b.dart' as _i741;
import '../first/patterns.dart' as _i173;
import '../first/same.dart' as _i179;
import '../second/same.dart' as _i387;
import '../user.dart' as _i205;
import '../uses_provider.dart' as _i726;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i741.BPart>(() => _i741.BPart());
    gh.factory<_i726.UsesProvider>(() => _i726.UsesProvider());
    gh.factory<_i961.ABloc>(() => _i961.ABloc());
    gh.factory<_i205.UserRepository>(() => _i205.UserRepository(
          gh<_i741.BPart>(),
          owner: gh<_i741.BOwner>(),
        ));
    gh.factoryParam<_i173.Unnamed, dynamic>((_) => _i173.Unnamed(_));
    gh.factory<_i179.Same>(() => _i179.Same());
    gh.factory<_i387.Same>(() => _i387.Same());
    return this;
  }
}
