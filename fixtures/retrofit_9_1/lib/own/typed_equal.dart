import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'typed_equal.g.dart';

enum First { x, y }

enum Second { x }

class Values extends TypedExtras {
  const Values(this.value);
  final Object value;
}

/// Values that are only equal after the conversion.
@RestApi()
abstract class EqualApi {
  factory EqualApi(Dio dio) = _EqualApi;

  @GET('/a')
  @Values({First.x, Second.x, First.y})
  Future<void> inSet();

  @GET('/b')
  @Values({First.x: 1, First.y: 2, Second.x: 3})
  Future<void> inMap();

  @GET('/c')
  @Values({[1], [1, 2]})
  Future<void> lists();
}
