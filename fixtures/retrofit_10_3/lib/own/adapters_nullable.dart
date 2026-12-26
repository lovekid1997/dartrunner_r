import 'package:retrofit/retrofit.dart';

import 'adapters.dart';
import 'models.dart';

part 'adapters_nullable.g.dart';

@RestApi(callAdapter: ToEither)
abstract class NullableAdapter {
  @GET('/')
  Future<Either<Entry?, String>> one();
  @GET('/')
  Future<Either<List<Entry?>?, String>> list();
  @GET('/')
  Future<Either<X, String>> generic<X>(@Query('a') X x);
}
