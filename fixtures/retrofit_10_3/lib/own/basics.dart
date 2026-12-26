import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'basics.g.dart';

@RestApi(baseUrl: '/base')
abstract class Basics<T> {
  factory Basics(Dio dio, {String? baseUrl}) = _Basics<T>;

  @GET('/p/{a}/{a}/{shade}/{tone}/{Other}')
  Future<void> path(
    @Path() int a,
    @Path() Shade shade,
    @Path() Tone tone,
    @Path('Other') String other,
  );
  @GET('/q')
  Future<List<Shade>> query(
    @Query('a') Shade a,
    @Query('b') Shade? b,
    @Query('c') Tone c,
    @Query('d') Tone? d,
    @Query('e') Entry e,
    @Query('f') DateTime? f,
    @Query('g') List<int>? g,
    @Query('h') Child? h,
  );
  @GET('/q')
  Future<Shade> queries(@Queries() Map<String, dynamic>? map, @Queries() Entry entry);
  @GET('/r')
  Future<Tone?> tone();
  @GET('/r')
  Future<Object> object();
  @GET('/r')
  Future<Object?> maybeObject();
  @GET('/r')
  Future<List<Object>> objects();
  @GET('/r')
  Future<Map<String, Object?>> objectMap();
  @GET('/r')
  Future<dynamic> anything();
  @GET('/r')
  Future<Entry?> maybe();
  @GET('/r')
  Future<List<Entry?>?> maybes();
  @GET('/r')
  Future<Map<String, int?>?> counts();
  @GET('/r')
  Future<Map<String, List<Entry>>> lists();
  @GET('/r')
  Future<Map<String, List<Holder<Entry>>>> holderLists();
  @GET('/r')
  Future<Map<String, Holder<List<Entry>>>> holders();
  @GET('/r')
  Future<Holder<List<dynamic>>> dynamics();
  @GET('/r')
  Future<Holder<List<Entry>?>?> nested();
  @GET('/r')
  Future<Holder<Holder<int?>>> deep();
  @GET('/r')
  Future<Page<Entry>> page();
  @GET('/r')
  Future<BuiltList<Entry>> built();
  @GET('/r')
  Future<HttpResponse<Entry>> response();
  @GET('/r')
  Future<HttpResponse<void>> emptyResponse();
  @GET('/r')
  Stream<Entry> stream();
  @GET('/r')
  Future<FromText> text();
  @GET('/r')
  Future<FromText?> maybeText();
  @GET('/r')
  Future<FromNullable> fromNullable();
  @GET('/r')
  Future<Parsed> parsed();
  @POST('/b')
  Future<void> map(@Body() Map<String, dynamic> body);
  @POST('/b')
  Future<void> maybeMap(@Body(nullToAbsent: true) Map<String, dynamic>? body);
  @POST('/b')
  Future<void> list(@Body() List<Entry> body);
  @POST('/b')
  Future<void> maybeList(@Body() List<Entry>? body);
  @POST('/b')
  Future<void> child(@Body() Child body);
  @POST('/b')
  Future<void> plain(@Body() Plain body);
  @POST('/b')
  Future<void> onlyFrom(@Body(nullToAbsent: true) OnlyFrom? body);
  @POST('/b')
  Future<void> holder(@Body() Holder<List<Entry>> body);
  @POST('/b')
  Future<void> file(@Body() File body);
  @POST('/b')
  Future<void> flags({
    @Query('a') required int? a,
    @Query('b') int? b,
    @Query('c') int c = 1,
    @Query('d') required int d,
  });
  @Lookup('/sub')
  @Headers({'a': 'b', 'c': 1, 'd': 1.5, 'e': true, 'f': null})
  Future<void> subclass(@Header('a') String a);
}
