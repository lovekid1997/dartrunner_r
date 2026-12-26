import 'package:injectable/injectable.dart';

abstract class Store {}

@dev
@Injectable(as: Store)
class DevStore implements Store {
  DevStore(this.clock);
  final Clock clock;
}

@prod
@Injectable(as: Store)
class ProdStore implements Store {}

abstract class Clock {}

@dev
@Injectable(as: Clock)
class DevClock implements Clock {
  DevClock(this.base);
  final Base base;
}

@prod
@test
@Injectable(as: Clock)
class ProdClock implements Clock {}

@injectable
class Base {}

@dev
@prod
@injectable
class Both {
  Both(this.store, this.clock);
  final Store store;
  final Clock clock;
}

@injectable
class NoEnvironment {
  NoEnvironment(this.store, this.both);
  final Store store;
  final Both both;
}

@injectable
class Names {
  Names(@Named(kEnvironmentsName) this.names);
  final Set<String> names;
}
