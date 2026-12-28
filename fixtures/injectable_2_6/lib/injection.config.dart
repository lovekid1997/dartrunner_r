// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;
import 'dart:html' as _i957;
import 'dart:io' as _i497;

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:injectable_2_6_fixtures/class_constants/class_constants.dart'
    as _i356;
import 'package:injectable_2_6_fixtures/micro_package.module.dart' as _i686;
import 'package:injectable_2_6_fixtures/small/small.dart' as _i422;
import 'package:injectable_2_6_fixtures/src/api.dart' as _i117;
import 'package:injectable_2_6_fixtures/src/barrel.dart' as _i165;
import 'package:injectable_2_6_fixtures/src/marked.dart' as _i452;
import 'package:injectable_2_6_fixtures/src/modules.dart' as _i587;
import 'package:injectable_2_6_fixtures/src/plain/plain.dart' as _i891;
import 'package:injectable_2_6_fixtures/src/records.dart' as _i62;
import 'package:injectable_2_6_fixtures/src/services.dart' as _i251;

const String _x = 'x';
const String _a = 'a';
const String _b = 'b';
const String _dev = 'dev';
const String _prod = 'prod';
const String _mine = 'mine';
const String _test = 'test';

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
    final registerModule = _$RegisterModule(this);
    final simpleModule = _$SimpleModule();
    final fieldModule = _$FieldModule();
    gh.factory<_i117.Hidden>(() => _i117.Hidden(gh<_i117.Api>()));
    gh.singleton<_i251.Ready>(
      () => _i251.Ready(),
      signalsReady: true,
    );
    gh.factory<_i422.Small>(() => _i422.Small());
    gh.factory<_i526.Named>(() => names.first);
    gh.factory<_i526.LazySingleton>(() => names.lazy);
    await gh.factoryAsync<_i497.Directory>(
      () => registerModule.folder,
      preResolve: true,
    );
    gh.factory<Map<String, List<_i117.Api?>>>(() => registerModule.map);
    gh.factory<Duration>(() => simpleModule.duration);
    gh.factory<Stopwatch>(() => fieldModule.first);
    gh.factory<Symbol>(() => fieldModule.late);
    gh.factory<_i891.Plain>(() => const _i891.Plain());
    gh.factoryAsync<_i251.LateThing>(() => _i251.LateThing.create());
    gh.factory<_i251.Generic<dynamic>>(() => _i251.Generic<dynamic>());
    gh.factoryAsync<_i251.StartedLater>(() {
      final i = _i251.StartedLater();
      return i.start().then((_) => i);
    });
    gh.singleton<_i497.File>(
      () => registerModule.file(),
      dispose: _i587.closeFile,
    );
    await gh.singletonAsync<_i251.StartedSelf>(
      () => _i251.StartedSelf().start(),
      preResolve: true,
    );
    gh.lazySingleton<_i356.Service>(() => names.service());
    gh.lazySingleton<_i251.Closed>(
      () => _i251.Closed(),
      dispose: _i251.Closers.close,
    );
    gh.lazySingleton<_i251.Started>(
      () => _i251.Started()..start(),
      dispose: (i) => i.stop(),
    );
    gh.lazySingleton<_i117.Api>(() => const _i117.Api());
    gh.factory<String>(
      () => registerModule.base,
      instanceName: 'base',
    );
    gh.lazySingleton<_i251.Constant>(
      () => _i251.Constant(),
      registerFor: {_x},
    );
    gh.factoryParam<_i251.WithOneParam, List<int>?, dynamic>((
      ids,
      _,
    ) =>
        _i251.WithOneParam(ids));
    gh.factory<_i117.InPart>(() => _i117.InPart(gh<_i117.Hidden>()));
    gh.factory<_i251.Quoted>(
      () => _i251.Quoted(),
      instanceName: 'it\'sa$name',
    );
    gh.factory<_i251.Service>(
      () => _i251.NamedService(),
      instanceName: 'NamedService',
      registerFor: {
        _a,
        _b,
      },
    );
    gh.factory<_i251.Service>(
      () => _i251.DevService(),
      registerFor: {_dev},
    );
    gh.factory<_i251.Factories>(() =>
        _i251.Factories.from(gh<_i251.Service>(instanceName: 'ProdService')));
    gh.factory<String>(
      () => names.a,
      instanceName: 'first',
    );
    gh.factoryParam<String, int?, dynamic>(
      (
        id,
        _,
      ) =>
          registerModule.second(
        gh<_i117.Api>(),
        id,
      ),
      instanceName: 'second',
      registerFor: {_prod},
    );
    gh.factoryParam<_i251.WithParams, int, String?>((
      id,
      name,
    ) =>
        _i251.WithParams(
          gh<_i165.Api>(),
          id,
          name: name,
        ));
    gh.factoryAsync<_i587.ImplAsync>(
        () async => registerModule.method(await getAsync<_i251.LateThing>()));
    gh.factory<_i251.Custom>(
      () => _i251.Custom(),
      registerFor: {_mine},
    );
    gh.factoryAsync<_i251.NeedsLate>(() async => _i251.NeedsLate(
          await getAsync<_i251.LateThing>(),
          api: gh<_i165.Api>(),
        ));
    gh.factory<_i251.Types>(() => _i251.Types(
          gh<_i251.Creator>(),
          gh<_i251.Ids>(),
          gh<_i497.BytesBuilder>(),
          gh<_i957.Point<int>>(),
          gh<Uri>(),
          gh<_i687.Stream<_i687.Future<_i165.Api?>>>(),
        ));
    gh.lazySingleton<_i422.Smaller>(() => _i422.Smaller(gh<_i422.Small>()));
    gh.singletonWithDependencies<_i251.Waiter>(
      () => _i251.Waiter(gh<_i251.Ready>()),
      dependsOn: [
        _i251.Ready,
        _i251.AsyncThing,
      ],
      dispose: _i251.disposeWaiter,
    );
    gh.singleton<_i497.HttpClient>(() => registerModule.http(
          gh<_i117.Api>(),
          hidden: gh<_i117.Hidden>(),
        ));
    await gh.singletonAsync<_i251.AsyncThing>(
      () => _i251.AsyncThing.create(gh<_i165.Api>()),
      preResolve: true,
    );
    gh.singleton<_i891.PlainUser>(() => _i891.PlainUser(
          gh<_i891.Plain>(),
          other: gh<_i891.Plain>(),
        ));
    gh.lazySingleton<_i251.Service>(
      () => _i251.ProdService(
        gh<_i165.Api>(),
        gh<String>(instanceName: 'base'),
      ),
      registerFor: {
        _prod,
        _test,
      },
    );
    gh.factory<_i356.User>(
        () => _i356.User.create(gh<String>(instanceName: 'first')));
    gh.factory<_i251.FileUser>(() => _i251.FileUser(
          gh<_i497.File>(),
          gh<_i497.HttpClient>(),
        ));
    gh.factory<_i62.Records>(() => _i62.Records(
          gh<(int, {_i117.Api api, List<int>? ids})>(),
          gh<List<(int?, _i117.Api)>>(),
          gh<(_i117.Api,)?>(),
          gh<_i62.Named2<_i117.Api>>(),
        ));
    gh.lazySingleton<_i587.Client>(() => registerModule.client);
    gh.factory<_i587.Other>(() => registerModule.impl);
    gh.factory<_i452.Internal>(() => _i452.Internal());
    gh.factory<_i452.Marked>(() => _i452.Marked());
    return this;
  }

// initializes the registration of auth-scope dependencies inside of GetIt
  Future<_i174.GetIt> initAuthScope({_i174.ScopeDisposeFunc? dispose}) async {
    return _i526.GetItHelper(this).initScopeAsync(
      'auth',
      dispose: dispose,
      init: (_i526.GetItHelper gh) async {
        await gh.factoryAsync<_i251.ScopedAsync>(
          () => _i251.ScopedAsync.create(),
          preResolve: true,
        );
        gh.factory<_i251.InScope>(() => _i251.InScope(gh<_i165.Api>()));
      },
    );
  }

// initializes the registration of otherscope-scope dependencies inside of GetIt
  _i174.GetIt initOtherscopeScope({_i174.ScopeDisposeFunc? dispose}) {
    return _i526.GetItHelper(this).initScope(
      'otherscope',
      dispose: dispose,
      init: (_i526.GetItHelper gh) {
        gh.factory<_i251.InOther>(() => _i251.InOther(gh<_i251.InScope>()));
      },
    );
  }
}

class _$Names extends _i356.Names {}

class _$RegisterModule extends _i587.RegisterModule {
  _$RegisterModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i587.ImplAsync method() =>
      _i587.ImplAsync.create(await _getIt.getAsync<_i251.LateThing>());

  @override
  _i587.Client get client => _i587.Client(
        _getIt<_i117.Api>(),
        service: _getIt<_i251.Service>(),
      );

  @override
  _i587.Impl get impl => _i587.Impl(_getIt<_i587.Client>());
}

class _$SimpleModule extends _i587.SimpleModule {}

class _$FieldModule extends _i587.FieldModule {}
