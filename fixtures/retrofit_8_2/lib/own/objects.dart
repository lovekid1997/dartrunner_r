import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'objects.g.dart';

/// Left out for 8.0.0 and 8.0.1: the original fails for `Object`.
@RestApi()
abstract class Objects {
  @GET('/o')
  Future<Object> object();
  @GET('/o')
  Future<Object?> maybeObject();
}
