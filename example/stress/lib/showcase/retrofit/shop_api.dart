import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'shop_api.g.dart';

@RestApi(baseUrl: 'https://books.example.com/v1')
abstract class ShopApi {
  factory ShopApi(Dio dio, {String baseUrl}) = _ShopApi;

//#if retrofit_full
  @GET('/volumes/raw')
  Future<String> raw(@DioOptions() Options options);

//#endif
  @GET('/volumes')
  Future<List<Volume>> volumes(
    @Query('q') String? text,
    @Query('sort') String sort, {
    @Query('page') int page = 1,
    @Queries() Map<String, dynamic>? more,
  });

  @GET('/volumes/{id}')
  Future<HttpResponse<Volume>> volume(@Path('id') String id);

  @POST('/volumes')
  Future<Volume> add(@Body() Volume volume);

  @PUT('/volumes/{id}')
  Future<void> replace(@Path() int id, @Body() Map<String, dynamic> body);

  @PATCH('/volumes/{id}')
  Future<bool> rename(@Path() int id, @Field('title') String title);

  @DELETE('/volumes/{id}')
  Future<void> remove(@Path() int id);

  @POST('/volumes/{id}/cover')
  @MultiPart()
  Future<String> upload(
    @Path() int id,
    @Part(name: 'cover', contentType: 'image/png') File cover,
    @Part() String? caption,
  );

  @GET('/stock')
  Stream<Map<String, int>> stock();
}
