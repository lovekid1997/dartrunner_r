import 'package:retrofit/retrofit.dart';

import 'adapters.dart';
import 'models.dart';

part 'adapters_bounded.g.dart';

class Bounded<T extends Object> extends CallAdapter<Future<T>, Future<Either<T, String>>> {
  @override
  Future<Either<T, String>> adapt(Future<T> Function() call) async => Either();
}

@RestApi(callAdapter: Bounded)
abstract class BoundedAdapter {
  @GET('/')
  Future<Either<Entry, String>> one();
}
