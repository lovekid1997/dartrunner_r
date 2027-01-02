import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'api.g.dart';

@RestApi(baseUrl: 'https://example.com')
abstract class Api {
  factory Api(Dio dio, {String? baseUrl}) = _Api;

  @POST('/a')
  Future<Item> post(@Body() Item body);

  @GET('/b/{level}')
  Future<List<Item>> list(@Path() Level level, @Query('plain') Plain? plain, {@Queries() Item? all});

  @POST('/c')
  Future<Page<Item>> page(@Body() List<Item> bodies, @Field() Level level);

  @POST('/d')
  @FormUrlEncoded()
  Future<void> form(@Field('bare') Bare bare, @Field() Item? body);

  @POST('/e')
  @MultiPart()
  Future<HttpResponse<Map<String, Item>>> part(@Part() Item body, @Part(name: 'l') Level level);
}

/// The class itself has a primary constructor.
@RestApi()
abstract class Based._(final int a) {
  factory Based(Dio dio) = _Based;
  @GET('/f')
  Future<String> read();
}
