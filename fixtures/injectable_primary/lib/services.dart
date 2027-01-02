import 'package:injectable/injectable.dart';

abstract class Api {}

@injectable
class Empty();

@singleton
class Uses(final Empty empty, {@Named('n') final Empty? named, this.count = 1}) {
  final int count;
}

@Injectable(as: Api, env: ['dev'])
class Impl(Uses uses) implements Api;

@LazySingleton(as: Api, dispose: close)
@prod
class const Impl2(final Uses uses, [final Empty? e]) implements Api;

void close(Api api) {}

@injectable
class Parameters(final Uses uses, @factoryParam final int a, {@factoryParam required final String? b});

/// The factory method comes first.
@injectable
class Made(final int a) {
  @factoryMethod
  static Future<Made> make(Empty empty) async => Made(1);
}

@injectable
class Named2.make(final Uses uses);

@named
@injectable
class Child(super.uses, final Empty? own) extends Impl2;

@singleton
class Started(@Named.from(Child) final Child child) {
  @PostConstruct(preResolve: true)
  Future<void> start() async {}
}

@injectable
class Box<T>(final T value);

class Config(final String url);
