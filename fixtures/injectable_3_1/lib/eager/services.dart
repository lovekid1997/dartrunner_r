import 'package:injectable/injectable.dart';

/// Ordered before what it needs: a singleton moves it up, others keep the order.
@Order(-5)
@singleton
class Eager {
  Eager(Middle middle);
}

@lazySingleton
class Middle {
  Middle(Leaf leaf, @Named('b') Named2 named);
}

@Order(3)
@lazySingleton
class Leaf {}

@Order(-10)
@lazySingleton
class Lazy {
  Lazy(Late late);
}

@Order(10)
@injectable
class Late {}

@Order(-3)
@Named('a')
@Injectable()
class Named2 {
  Named2();
}

@module
abstract class Values {
  @Order(8)
  @Named('b')
  Named2 get b => Named2();

  @Order(-2)
  @preResolve
  @injectable
  Future<Ready> ready(Slow slow) async => Ready();

  @Order(4)
  Slow get slow => Slow();
}

class Ready {}

class Slow {}
