// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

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
import 'package:injectable_3_0_fixtures/cache/cached.dart' as _i776;
import 'package:injectable_3_0_fixtures/dev/services.dart' as _i56;
import 'package:injectable_3_0_fixtures/env/env.dart' as _i643;
import 'package:injectable_3_0_fixtures/small/small.dart' as _i1024;
import 'package:injectable_3_0_fixtures/src/api.dart' as _i654;
import 'package:injectable_3_0_fixtures/src/barrel.dart' as _i173;
import 'package:injectable_3_0_fixtures/src/marked.dart' as _i719;
import 'package:injectable_3_0_fixtures/src/modules.dart' as _i444;
import 'package:injectable_3_0_fixtures/src/plain/plain.dart' as _i65;
import 'package:injectable_3_0_fixtures/src/private.dart' as _i587;
import 'package:injectable_3_0_fixtures/src/records.dart' as _i327;
import 'package:injectable_3_0_fixtures/src/services.dart' as _i489;

const String _x = 'x';
const String _a = 'a';
const String _b = 'b';
const String _prod = 'prod';
const String _dev = 'dev';
const String _test = 'test';
const String _mine = 'mine';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule(this);
    final simpleModule = _$SimpleModule();
    final fieldModule = _$FieldModule();
    final setterModule = _$SetterModule();
    gh.factory<_i654.Hidden>(() => _i654.Hidden(gh<_i654.Api>()));
    gh.singleton<_i489.Ready>(() => _i489.Ready(), signalsReady: true);
    gh.factoryCached<_i776.Cached>(() => _i776.Cached());
    gh.factoryCachedAsync<_i776.CachedLater>(() => _i776.CachedLater.create());
    gh.factory<_i776.NotCached>(() => _i776.NotCached());
    gh.factory<_i56.Always>(() => _i56.Always());
    gh.factory<_i643.Base>(() => _i643.Base());
    gh.factory<_i1024.Small>(() => _i1024.Small());
    await gh.factoryAsync<_i497.Directory>(
      () => registerModule.folder,
      preResolve: true,
    );
    gh.factory<Map<String, List<_i654.Api?>>>(() => registerModule.map);
    gh.factory<Duration>(() => simpleModule.duration);
    gh.factory<Symbol>(() => fieldModule.late);
    gh.factory<Stopwatch>(() => fieldModule.first);
    gh.factory<StringBuffer>(() => setterModule.second);
    gh.factory<Runes>(() => setterModule.third);
    gh.factory<RegExp>(() => setterModule.fourth);
    gh.factory<_i65.Plain>(() => const _i65.Plain());
    gh.factoryAsync<_i489.LateThing>(() => _i489.LateThing.create());
    gh.factory<_i489.Generic<dynamic>>(() => _i489.Generic<dynamic>());
    gh.factoryAsync<_i489.StartedLater>(() {
      final i = _i489.StartedLater();
      return i.start().then((_) => i);
    });
    gh.singleton<_i497.File>(
      () => registerModule.file(),
      dispose: _i444.closeFile,
    );
    await gh.singletonAsync<_i489.StartedSelf>(
      () => _i489.StartedSelf().start(),
      preResolve: true,
    );
    gh.lazySingleton<_i654.Api>(() => const _i654.Api());
    gh.lazySingleton<_i489.Closed>(
      () => _i489.Closed(),
      dispose: _i489.Closers.close,
    );
    gh.lazySingleton<_i489.Started>(
      () => _i489.Started()..start(),
      dispose: (i) => i.stop(),
    );
    gh.factoryCachedParamAsync<_i776.CachedParamLater, int?, dynamic>(
      (id, _) async =>
          _i776.CachedParamLater(await getAsync<_i776.CachedLater>(), id),
    );
    gh.factoryParam<_i489.WithParams, int, String?>(
      (id, name) => _i489.WithParams(gh<_i173.Api>(), id, name: name),
    );
    gh.singletonWithDependencies<_i489.Waiter>(
      () => _i489.Waiter(gh<_i489.Ready>()),
      dependsOn: [_i489.Ready, _i489.AsyncThing],
      dispose: _i489.disposeWaiter,
    );
    gh.factory<String>(() => registerModule.base, instanceName: 'base');
    gh.lazySingleton<_i489.Constant>(() => _i489.Constant(), registerFor: {_x});
    gh.factory<_i489.Factories>(
      () =>
          _i489.Factories.from(gh<_i489.Service>(instanceName: 'ProdService')),
    );
    gh.factory<_i489.Service>(
      () => _i489.NamedService(),
      instanceName: 'NamedService',
      registerFor: {_a, _b},
    );
    gh.factory<_i643.Names>(
      () => _i643.Names(gh<Set<String>>(instanceName: '__environments__')),
    );
    gh.lazySingleton<_i776.Shared>(
      () => _i776.Two(gh<_i776.Cached>()),
      instanceName: 'Two',
    );
    gh.factory<_i587.Private>(() => _i587.Private.first(gh<_i654.Api>()));
    gh.factory<_i56.OnlyProd>(
      () => _i56.OnlyProd(gh<_i56.Always>()),
      registerFor: {_prod},
    );
    gh.factory<_i56.OnlyDev>(() => _i56.OnlyDev(), registerFor: {_dev});
    gh.factory<_i489.Quoted>(() => _i489.Quoted(), instanceName: 'it\'sa$name');
    gh.factory<_i56.X>(
      () => _i56.X(gh<_i56.Always>()),
      registerFor: {_x, _prod},
    );
    gh.factoryAsync<_i444.ImplAsync>(
      () async => registerModule.method(await getAsync<_i489.LateThing>()),
    );
    gh.lazySingleton<_i1024.Smaller>(() => _i1024.Smaller(gh<_i1024.Small>()));
    gh.factory<_i489.Service>(() => _i489.DevService(), registerFor: {_dev});
    gh.factory<_i489.Types>(
      () => _i489.Types(
        gh<_i489.Creator>(),
        gh<_i489.Ids>(),
        gh<_i497.BytesBuilder>(),
        gh<_i957.Point<int>>(),
        gh<Uri>(),
        gh<_i687.Stream<_i687.Future<_i173.Api?>>>(),
      ),
    );
    gh.factory<_i643.Clock>(
      () => _i643.DevClock(gh<_i643.Base>()),
      registerFor: {_dev},
    );
    gh.factoryCachedParam<_i776.CachedParam, int, String?>(
      (id, name) => _i776.CachedParam(gh<_i776.Cached>(), id: id, name: name),
    );
    gh.lazySingleton<_i776.Shared>(() => _i776.One(), instanceName: 'one');
    gh.factory<_i643.Clock>(
      () => _i643.ProdClock(),
      registerFor: {_prod, _test},
    );
    gh.factoryParam<_i776.NamedParam, int, List<_i776.Cached>?>(
      (a, list) => _i776.NamedParam(a: a, list: list),
      instanceName: 'param',
    );
    gh.factoryAsync<_i489.NeedsLate>(
      () async => _i489.NeedsLate(
        await getAsync<_i489.LateThing>(),
        api: gh<_i173.Api>(),
      ),
    );
    gh.factory<_i489.Custom>(() => _i489.Custom(), registerFor: {_mine});
    gh.lazySingleton<_i489.Service>(
      () =>
          _i489.ProdService(gh<_i173.Api>(), gh<String>(instanceName: 'base')),
      registerFor: {_prod, _test},
    );
    gh.factory<_i489.Aliases>(
      () => _i489.Aliases(gh<List<()>>(), gh<List<(int, _i173.Api?)>>()),
    );
    gh.lazySingleton<_i444.Client>(() => registerModule.client);
    gh.factory<_i654.InPart>(() => _i654.InPart(gh<_i654.Hidden>()));
    gh.factoryParam<_i489.WithOneParam, List<int>?, dynamic>(
      (ids, _) => _i489.WithOneParam(ids),
    );
    gh.factoryParam<String, int?, dynamic>(
      (id, _) => registerModule.second(gh<_i654.Api>(), id),
      instanceName: 'second',
      registerFor: {_prod},
    );
    gh.singleton<_i65.PlainUser>(
      () => _i65.PlainUser(gh<_i65.Plain>(), other: gh<_i65.Plain>()),
    );
    await gh.singletonAsync<_i489.AsyncThing>(
      () => _i489.AsyncThing.create(gh<_i173.Api>()),
      preResolve: true,
    );
    gh.factory<_i643.Store>(() => _i643.ProdStore(), registerFor: {_prod});
    gh.factory<_i327.Records>(
      () => _i327.Records(
        gh<(int, {_i654.Api api, List<int>? ids})>(),
        gh<List<(int?, _i654.Api)>>(),
        gh<(_i654.Api,)?>(),
        gh<_i327.Named2<_i654.Api>>(),
      ),
    );
    gh.singleton<_i497.HttpClient>(
      () => registerModule.http(gh<_i654.Api>(), hidden: gh<_i654.Hidden>()),
    );
    gh.factory<_i489.FileUser>(
      () => _i489.FileUser(gh<_i497.File>(), gh<_i497.HttpClient>()),
    );
    gh.factory<_i643.Store>(
      () => _i643.DevStore(gh<_i643.Clock>()),
      registerFor: {_dev},
    );
    gh.factory<_i444.Other>(() => registerModule.impl);
    gh.factory<_i643.Both>(
      () => _i643.Both(gh<_i643.Store>(), gh<_i643.Clock>()),
      registerFor: {_dev, _prod},
    );
    gh.factory<_i643.NoEnvironment>(
      () => _i643.NoEnvironment(gh<_i643.Store>(), gh<_i643.Both>()),
    );
    gh.factory<_i719.Internal>(() => _i719.Internal());
    gh.factory<_i719.Marked>(() => _i719.Marked());
    return this;
  }

  // initializes the registration of auth-scope dependencies inside of GetIt
  Future<_i174.GetIt> initAuthScope({_i174.ScopeDisposeFunc? dispose}) async {
    return _i526.GetItHelper(this).initScopeAsync(
      'auth',
      dispose: dispose,
      init: (_i526.GetItHelper gh) async {
        await gh.factoryAsync<_i489.ScopedAsync>(
          () => _i489.ScopedAsync.create(),
          preResolve: true,
        );
        gh.factory<_i489.InScope>(() => _i489.InScope(gh<_i173.Api>()));
      },
    );
  }

  // initializes the registration of otherscope-scope dependencies inside of GetIt
  _i174.GetIt initOtherscopeScope({_i174.ScopeDisposeFunc? dispose}) {
    return _i526.GetItHelper(this).initScope(
      'otherscope',
      dispose: dispose,
      init: (_i526.GetItHelper gh) {
        gh.factory<_i489.InOther>(() => _i489.InOther(gh<_i489.InScope>()));
      },
    );
  }
}

class _$RegisterModule extends _i444.RegisterModule {
  _$RegisterModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i444.ImplAsync method() =>
      _i444.ImplAsync.create(await _getIt.getAsync<_i489.LateThing>());

  @override
  _i444.Client get client =>
      _i444.Client(_getIt<_i654.Api>(), service: _getIt<_i489.Service>());

  @override
  _i444.Impl get impl => _i444.Impl(_getIt<_i444.Client>());
}

class _$SimpleModule extends _i444.SimpleModule {}

class _$FieldModule extends _i444.FieldModule {}

class _$SetterModule extends _i444.SetterModule {}
