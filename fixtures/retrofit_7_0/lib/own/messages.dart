import 'package:dio/dio.dart' hide Headers;
import 'package:protobuf/protobuf.dart';
import 'package:retrofit/retrofit.dart';

import 'proto.dart';

part 'messages.g.dart';

/// Before 8.0.0 protobuf types are like other classes.
@RestApi()
abstract class Messages {
  @GET('/m')
  Future<Jsonful> one();
  @POST('/m')
  Future<void> send(@Body() Jsonful body, @Query('l') Level level);
  @POST('/m')
  Future<void> plain(@Body() Note body);
}
