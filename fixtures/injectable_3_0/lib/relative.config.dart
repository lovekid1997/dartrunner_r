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
import 'package:injectable_3_0_fixtures/src/api.dart' as _i654;
import 'package:injectable_3_0_fixtures/src/barrel.dart' as _i173;
import 'package:injectable_3_0_fixtures/src/micro.dart' as _i649;

import 'cache/cached.dart' as _i360;
import 'dev/services.dart' as _i743;
import 'env/env.dart' as _i522;
import 'small/small.dart' as _i87;
import 'src/api.dart' as _i125;
import 'src/barrel.dart' as _i349;
import 'src/marked.dart' as _i497;
import 'src/modules.dart' as _i370;
import 'src/plain/plain.dart' as _i315;
import 'src/private.dart' as _i402;
import 'src/records.dart' as _i28;
import 'src/services.dart' as _i151;

const String _x = 'x';
const String _a = 'a';
const String _b = 'b';
const String _prod = 'prod';
const String _dev = 'dev';
const String _test = 'test';
const String _mine = 'mine';

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $configure(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
  T Function<T>(T)? constructorCallback,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final ccb = constructorCallback ?? <T>(_) => _;
  await _i649.FirstModule().init(gh);
  final registerModule = _$RegisterModule(getIt);
  final simpleModule = _$SimpleModule();
  final fieldModule = _$FieldModule();
  final setterModule = _$SetterModule();
  gh.factory<_i125.Hidden>(() => ccb(_i125.Hidden(gh<_i125.Api>())));
  gh.singleton<_i151.Ready>(() => ccb(_i151.Ready()), signalsReady: true);
  gh.factoryCached<_i360.Cached>(() => ccb(_i360.Cached()));
  gh.factoryCachedAsync<_i360.CachedLater>(
    () => ccb(_i360.CachedLater.create()),
  );
  gh.factory<_i360.NotCached>(() => ccb(_i360.NotCached()));
  gh.factory<_i743.Always>(() => ccb(_i743.Always()));
  gh.factory<_i522.Base>(() => ccb(_i522.Base()));
  gh.factory<_i87.Small>(() => ccb(_i87.Small()));
  await gh.factoryAsync<_i497.Directory>(
    () => ccb(registerModule.folder),
    preResolve: true,
  );
  gh.factory<Map<String, List<_i125.Api?>>>(() => ccb(registerModule.map));
  gh.factory<Duration>(() => ccb(simpleModule.duration));
  gh.factory<Symbol>(() => ccb(fieldModule.late));
  gh.factory<Stopwatch>(() => ccb(fieldModule.first));
  gh.factory<StringBuffer>(() => ccb(setterModule.second));
  gh.factory<Runes>(() => ccb(setterModule.third));
  gh.factory<RegExp>(() => ccb(setterModule.fourth));
  gh.factory<_i315.Plain>(() => ccb(const _i315.Plain()));
  gh.factoryAsync<_i151.LateThing>(() => ccb(_i151.LateThing.create()));
  gh.factory<_i151.Generic<dynamic>>(() => ccb(_i151.Generic<dynamic>()));
  gh.factoryAsync<_i151.StartedLater>(() {
    final i = ccb(_i151.StartedLater());
    return i.start().then((_) => i);
  });
  gh.singleton<_i497.File>(
    () => ccb(registerModule.file()),
    dispose: _i370.closeFile,
  );
  await gh.singletonAsync<_i151.StartedSelf>(
    () => ccb(_i151.StartedSelf()).start(),
    preResolve: true,
  );
  gh.lazySingleton<_i125.Api>(() => ccb(const _i125.Api()));
  gh.lazySingleton<_i151.Closed>(
    () => ccb(_i151.Closed()),
    dispose: _i151.Closers.close,
  );
  gh.lazySingleton<_i151.Started>(
    () => ccb(_i151.Started())..start(),
    dispose: (i) => i.stop(),
  );
  gh.factoryCachedParamAsync<_i360.CachedParamLater, int?, dynamic>(
    (id, _) async =>
        ccb(_i360.CachedParamLater(await gh.getAsync<_i360.CachedLater>(), id)),
  );
  gh.factoryParam<_i151.WithParams, int, String?>(
    (id, name) => ccb(_i151.WithParams(gh<_i349.Api>(), id, name: name)),
  );
  gh.singletonWithDependencies<_i151.Waiter>(
    () => ccb(_i151.Waiter(gh<_i151.Ready>())),
    dependsOn: [_i151.Ready, _i151.AsyncThing],
    dispose: _i151.disposeWaiter,
  );
  gh.factory<String>(() => ccb(registerModule.base), instanceName: 'base');
  gh.lazySingleton<_i151.Constant>(
    () => ccb(_i151.Constant()),
    registerFor: {_x},
  );
  gh.factory<_i151.Factories>(
    () => ccb(
      _i151.Factories.from(gh<_i151.Service>(instanceName: 'ProdService')),
    ),
  );
  gh.factory<_i151.Service>(
    () => ccb(_i151.NamedService()),
    instanceName: 'NamedService',
    registerFor: {_a, _b},
  );
  gh.factory<_i522.Names>(
    () => ccb(_i522.Names(gh<Set<String>>(instanceName: '__environments__'))),
  );
  gh.lazySingleton<_i360.Shared>(
    () => ccb(_i360.Two(gh<_i360.Cached>())),
    instanceName: 'Two',
  );
  gh.factory<_i402.Private>(() => ccb(_i402.Private.first(gh<_i125.Api>())));
  gh.factory<_i743.OnlyProd>(
    () => ccb(_i743.OnlyProd(gh<_i743.Always>())),
    registerFor: {_prod},
  );
  gh.factory<_i743.OnlyDev>(() => ccb(_i743.OnlyDev()), registerFor: {_dev});
  gh.factory<_i151.Quoted>(
    () => ccb(_i151.Quoted()),
    instanceName: 'it\'sa$name',
  );
  gh.factory<_i743.X>(
    () => ccb(_i743.X(gh<_i743.Always>())),
    registerFor: {_x, _prod},
  );
  gh.factoryAsync<_i370.ImplAsync>(
    () async =>
        ccb(registerModule.method(await gh.getAsync<_i151.LateThing>())),
  );
  gh.lazySingleton<_i87.Smaller>(() => ccb(_i87.Smaller(gh<_i87.Small>())));
  gh.factory<_i151.Service>(() => ccb(_i151.DevService()), registerFor: {_dev});
  gh.factory<_i151.Types>(
    () => ccb(
      _i151.Types(
        gh<_i151.Creator>(),
        gh<_i151.Ids>(),
        gh<_i497.BytesBuilder>(),
        gh<_i957.Point<int>>(),
        gh<Uri>(),
        gh<_i687.Stream<_i687.Future<_i349.Api?>>>(),
      ),
    ),
  );
  gh.factory<_i522.Clock>(
    () => ccb(_i522.DevClock(gh<_i522.Base>())),
    registerFor: {_dev},
  );
  gh.factoryCachedParam<_i360.CachedParam, int, String?>(
    (id, name) =>
        ccb(_i360.CachedParam(gh<_i360.Cached>(), id: id, name: name)),
  );
  gh.lazySingleton<_i360.Shared>(() => ccb(_i360.One()), instanceName: 'one');
  gh.factory<_i522.Clock>(
    () => ccb(_i522.ProdClock()),
    registerFor: {_prod, _test},
  );
  gh.factoryParam<_i360.NamedParam, int, List<_i360.Cached>?>(
    (a, list) => ccb(_i360.NamedParam(a: a, list: list)),
    instanceName: 'param',
  );
  gh.factoryAsync<_i151.NeedsLate>(
    () async => ccb(
      _i151.NeedsLate(
        await gh.getAsync<_i151.LateThing>(),
        api: gh<_i349.Api>(),
      ),
    ),
  );
  gh.factory<_i151.Custom>(() => ccb(_i151.Custom()), registerFor: {_mine});
  gh.lazySingleton<_i151.Service>(
    () => ccb(
      _i151.ProdService(gh<_i349.Api>(), gh<String>(instanceName: 'base')),
    ),
    registerFor: {_prod, _test},
  );
  gh.factory<_i151.Aliases>(
    () => ccb(_i151.Aliases(gh<List<()>>(), gh<List<(int, _i173.Api?)>>())),
  );
  gh.lazySingleton<_i370.Client>(() => ccb(registerModule.client));
  gh.factory<_i125.InPart>(() => ccb(_i125.InPart(gh<_i125.Hidden>())));
  gh.factoryParam<_i151.WithOneParam, List<int>?, dynamic>(
    (ids, _) => ccb(_i151.WithOneParam(ids)),
  );
  gh.factoryParam<String, int?, dynamic>(
    (id, _) => ccb(registerModule.second(gh<_i125.Api>(), id)),
    instanceName: 'second',
    registerFor: {_prod},
  );
  gh.singleton<_i315.PlainUser>(
    () => ccb(_i315.PlainUser(gh<_i315.Plain>(), other: gh<_i315.Plain>())),
  );
  await gh.singletonAsync<_i151.AsyncThing>(
    () => ccb(_i151.AsyncThing.create(gh<_i349.Api>())),
    preResolve: true,
  );
  gh.factory<_i522.Store>(() => ccb(_i522.ProdStore()), registerFor: {_prod});
  gh.factory<_i28.Records>(
    () => ccb(
      _i28.Records(
        gh<(int, {_i654.Api api, List<int>? ids})>(),
        gh<List<(int?, _i654.Api)>>(),
        gh<(_i654.Api,)?>(),
        gh<_i28.Named2<_i125.Api>>(),
      ),
    ),
  );
  gh.singleton<_i497.HttpClient>(
    () => ccb(registerModule.http(gh<_i125.Api>(), hidden: gh<_i125.Hidden>())),
  );
  gh.factory<_i151.FileUser>(
    () => ccb(_i151.FileUser(gh<_i497.File>(), gh<_i497.HttpClient>())),
  );
  gh.factory<_i522.Store>(
    () => ccb(_i522.DevStore(gh<_i522.Clock>())),
    registerFor: {_dev},
  );
  gh.factory<_i370.Other>(() => ccb(registerModule.impl));
  gh.factory<_i522.Both>(
    () => ccb(_i522.Both(gh<_i522.Store>(), gh<_i522.Clock>())),
    registerFor: {_dev, _prod},
  );
  gh.factory<_i522.NoEnvironment>(
    () => ccb(_i522.NoEnvironment(gh<_i522.Store>(), gh<_i522.Both>())),
  );
  gh.factory<_i497.Internal>(() => ccb(_i497.Internal()));
  gh.factory<_i497.Marked>(() => ccb(_i497.Marked()));
  return getIt;
}

// initializes the registration of auth-scope dependencies inside of GetIt
Future<_i174.GetIt> initAuthScope(
  _i174.GetIt getIt, {
  _i174.ScopeDisposeFunc? dispose,
}) async {
  return _i526.GetItHelper(getIt).initScopeAsync(
    'auth',
    dispose: dispose,
    init: (_i526.GetItHelper gh) async {
      await gh.factoryAsync<_i151.ScopedAsync>(
        () => ccb(_i151.ScopedAsync.create()),
        preResolve: true,
      );
      gh.factory<_i151.InScope>(() => ccb(_i151.InScope(gh<_i349.Api>())));
      await _i649.SecondModule().init(gh);
    },
  );
}

// initializes the registration of otherscope-scope dependencies inside of GetIt
_i174.GetIt initOtherscopeScope(
  _i174.GetIt getIt, {
  _i174.ScopeDisposeFunc? dispose,
}) {
  return _i526.GetItHelper(getIt).initScope(
    'otherscope',
    dispose: dispose,
    init: (_i526.GetItHelper gh) {
      gh.factory<_i151.InOther>(() => ccb(_i151.InOther(gh<_i151.InScope>())));
    },
  );
}

class _$RegisterModule extends _i370.RegisterModule {
  _$RegisterModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i370.ImplAsync method() =>
      _i370.ImplAsync.create(await _getIt.getAsync<_i151.LateThing>());

  @override
  _i370.Client get client =>
      _i370.Client(_getIt<_i125.Api>(), service: _getIt<_i151.Service>());

  @override
  _i370.Impl get impl => _i370.Impl(_getIt<_i370.Client>());
}

class _$SimpleModule extends _i370.SimpleModule {}

class _$FieldModule extends _i370.FieldModule {}

class _$SetterModule extends _i370.SetterModule {}
