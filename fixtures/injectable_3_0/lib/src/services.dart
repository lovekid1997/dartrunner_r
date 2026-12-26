import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:injectable/injectable.dart' as inj;
import 'package:injectable/injectable.dart';

import 'barrel.dart';

abstract class Service {}

@Environment('dev')
@Injectable(as: Service)
class DevService implements Service {}

@prod
@test
@LazySingleton(as: Service)
class ProdService implements Service {
  ProdService(this.api, @Named('base') this.base);
  final Api api;
  final String base;
}

@Injectable(as: Service, env: ['a', 'b'])
@named
class NamedService implements Service {}

@Singleton(signalsReady: true, order: -1)
class Ready {}

@Singleton(dependsOn: [Ready, AsyncThing], dispose: disposeWaiter)
class Waiter {
  Waiter(this.ready);
  final Ready ready;
}

FutureOr<void> disposeWaiter(Waiter waiter) {}

@LazySingleton(dispose: Closers.close)
class Closed {}

abstract class Closers {
  static void close(Closed closed) {}
}

@inj.singleton
class AsyncThing {
  AsyncThing._();

  @FactoryMethod(preResolve: true)
  static Future<AsyncThing> create(Api api) async => AsyncThing._();
}

@injectable
class LateThing {
  LateThing();

  @factoryMethod
  static Future<LateThing> create() async => LateThing();
}

@injectable
class NeedsLate {
  NeedsLate(this.thing, {required this.api, @ignoreParam this.skipped});
  final LateThing thing;
  final Api api;
  final int? skipped;
}

@injectable
class WithParams {
  WithParams(this.api, @factoryParam this.id, {@factoryParam this.name});
  final Api api;
  final int id;
  final String? name;
}

@injectable
class WithOneParam {
  WithOneParam(@factoryParam this.ids);
  final List<int>? ids;
}

@injectable
class Generic<T extends num> {
  final T? value = null;
}

typedef Creator = Api Function(int id);
typedef Ids = Map<String, List<int>>;

@injectable
class Types {
  Types(this.creator, this.ids, this.bytes, this.point, this.uri, this.stream);
  final Creator creator;
  final Ids? ids;
  final BytesBuilder bytes;
  final Point<int> point;
  final Uri uri;
  final Stream<Future<Api?>> stream;
}

@lazySingleton
class Started {
  @postConstruct
  void start() {}

  @disposeMethod
  Future<void> stop() async {}
}

@singleton
class StartedSelf {
  @PostConstruct(preResolve: true)
  Future<StartedSelf> start() async => this;
}

@injectable
class StartedLater {
  @postConstruct
  Future<void> start([int? a]) async {}
}

@Scope('auth')
@injectable
class InScope {
  InScope(this.api);
  final Api api;
}

@Injectable(scope: 'other scope')
class InOther {
  InOther(this.scope);
  final InScope scope;
}

@Injectable(scope: 'auth')
@preResolve
class ScopedAsync {
  ScopedAsync();

  @factoryMethod
  static Future<ScopedAsync> create() async => ScopedAsync();
}

abstract class Built {
  @factoryMethod
  factory Built.from(@Named.from(ProdService) Service service) = _Built;
}

@injectable
abstract class Factories implements Built {
  @factoryMethod
  factory Factories.from(@Named.from(ProdService) Service service) =>
      throw service;
}

class _Built implements Built {
  _Built(Service service);
}

class Dev extends Injectable {
  const Dev() : super(env: const ['mine']);
}

const mine = LazySingleton(env: ['x']);

@Dev()
class Custom {}

@mine
class Constant {}

@Named("it's a \$name")
@injectable
class Quoted {}

@injectable
class FileUser {
  FileUser(this.file, this.client);
  final File file;
  final HttpClient client;
}

class Constructors {
  Constructors();
  @factoryMethod
  Constructors.named(Api api);
}

class ConstFactory {
  const ConstFactory._();
  @factoryMethod
  const factory ConstFactory() = ConstFactory._;
}

typedef Pair = (int, Api?);

@injectable
class Aliases {
  Aliases(this.pairs, this.other);
  final List<Pair> pairs;
  final List<(int, Api?)> other;
}
