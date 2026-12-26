import 'package:injectable/injectable.dart';

@Injectable(cache: true)
class Cached {}

@Injectable(cache: true)
class CachedParam {
  CachedParam(this.cached, {@factoryParam required this.id, @factoryParam this.name});
  final Cached cached;
  final int id;
  final String? name;
}

@Injectable(cache: true)
class CachedLater {
  @factoryMethod
  static Future<CachedLater> create() async => CachedLater();
}

@Injectable(cache: true)
class CachedParamLater {
  CachedParamLater(this.later, @factoryParam this.id);
  final CachedLater later;
  final int? id;
}

@Injectable(cache: false)
class NotCached {}

abstract class Shared {}

@Named('one')
@LazySingleton(as: Shared)
class One implements Shared {}

@named
@LazySingleton(as: Shared)
class Two implements Shared {
  Two(this.cached);
  final Cached cached;
}

@Named('param')
@injectable
class NamedParam {
  NamedParam({@factoryParam this.a = 1, @factoryParam this.list});
  final int a;
  final List<Cached>? list;
}
