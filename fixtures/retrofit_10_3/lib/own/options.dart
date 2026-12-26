import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'options.g.dart';

@RestApi()
abstract class WithOptions {
  @POST('/b')
  Future<void> custom(@DioOptions() Options options, @Body() Entry? body);
}

@RestApi()
abstract class AfterOptions {
  @GET('/')
  Future<void> nothing();
}
