import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'dynamic_values.g.dart';

@RestApi()
abstract class DynamicValues {
  factory DynamicValues(Dio dio) = _DynamicValues;

  @GET('/a')
  Future<void> query(@Query('q') dynamic q, @Query('u') u);

  @GET('/a')
  Future<void> queries(@Queries() dynamic q);

  @POST('/a')
  Future<void> body(@Body() dynamic body);

  @POST('/a')
  Future<dynamic> field(@Field() dynamic a, @Header('h') dynamic h);
}
