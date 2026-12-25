// Protobuf messages and enums.

import 'package:dio/dio.dart' hide Headers;
import 'package:protobuf/protobuf.dart';
import 'package:retrofit/retrofit.dart';

import 'proto.dart';
import 'wire.dart';

part 'proto_api.g.dart';

@RestApi()
abstract class Messages {
  @GET('/message')
  Future<Note> note(@DioOptions() Options options);

  @GET('/message/wrapped')
  Future<HttpResponse<Note>> wrapped();

  @GET('/message/maybe')
  Stream<Note?> maybe();

  @GET('/message/replaced')
  @Headers({'Accept': 'text/plain', 'Content-Type': 'text/plain'})
  Future<Note> replaced();

  @POST('/message')
  Future<void> send(@Body() Note body);

  @POST('/message/exchange')
  @Headers({'CONTENT-TYPE': 'text/plain'})
  Future<Note> exchange(@Body() Note body);

  @GET('/message/levels')
  Future<void> levels(@Query('level') Level level, @Query('maybe') Level? maybe);
}
