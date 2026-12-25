import 'dart:ffi';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:protobuf/protobuf.dart';
import 'package:retrofit/retrofit.dart';

import 'annotation_models.dart';
import 'proto.dart';

part 'features.g.dart';

@RestApi()
abstract class Messages {
  @GET('/m')
  Future<Note> note();
  @GET('/m')
  Future<HttpResponse<Note>> wrapped();
  @GET('/m')
  Future<GeneratedMessage> base();
  @GET('/m')
  Stream<Jsonful?> maybe();
  @GET('/m')
  @Headers({'Accept': 'text/plain', 'Content-Type': 'text/plain'})
  Future<Note> replaced();
  @POST('/m')
  Future<void> send(@Body() Note body);
  @POST('/m')
  @Headers({'CONTENT-TYPE': 'text/plain'})
  Future<Note> exchange(@Body() Note? body);
  @POST('/m')
  Future<void> sendBase(@Body() GeneratedMessage body);
  @POST('/m')
  Future<void> sendJsonful(@Body() Jsonful body);
  @GET('/m')
  Future<void> levels(
    @Query('level') Level level,
    @Query('maybe') Level? maybe,
    @Queries() Level? all,
  );
}

@RestApi()
abstract class Nulls {
  @GET('/n')
  @PreventNullToAbsent()
  Future<void> query(@Query('a') String? a, @Header('b') String? b);
  @POST('/n')
  @PreventNullToAbsent()
  Future<void> field(@Field() String? a);
  @POST('/n')
  @PreventNullToAbsent()
  Future<void> map(@Body(nullToAbsent: true) Map<String, dynamic> body);
  @POST('/n')
  @PreventNullToAbsent()
  Future<void> entry(@Body(nullToAbsent: true) Entry body);
  @POST('/n')
  Future<void> absent(@Body(nullToAbsent: true) Entry body);
}

@RestApi()
abstract class Later {
  @GET('/e')
  Future<void> extras(
    @Extras() Map<String, dynamic> a,
    @Extras() Entry? b,
    @Extras() Level c,
    @Extras() String d,
  );
  @GET('/o')
  Future<Object> object();
  @GET('/o')
  Future<Object?> maybeObject();
  @POST('/f')
  Future<void> file(@Body() File file);
  @GET('/p/{named}/{plain}')
  Future<void> paths(@Path() Tone named, @Path() Shade plain);
  @GET('/b')
  Future<BigInt> big(@Query('n') BigInt n, @Query('l') Long l);
  @GET('/l')
  Future<List<Shade>> shades();
  @GET('/g')
  Future<Factory<Entry>> factory();
  @GET('/g')
  Future<NotFactory<Entry>> notFactory();
  @GET('/g')
  Future<BuiltList<Factory<Entry>>> factories();
  @GET('/v')
  Stream<void> nothing();
  @GET('/v')
  Future<HttpResponse<void>> wrappedNothing();
  @POST('/p')
  @MultiPart()
  Future<void> parts(
    @Part() Shade shade,
    @Part() Shade? maybe,
    @Part(name: 'm') Map<String, int> map,
  );
  @POST('/p')
  @MultiPart()
  Future<void> onlyMap(@Path() String id, @Query('q') int q, @Part() Map<String, dynamic> map);
  @POST('/p')
  @MultiPart()
  Future<void> mapAndPart(@Part() Map<String, dynamic> map, @Part() String text);
}

@RestApi(parser: Parser.FlutterCompute)
abstract class Computing {
  @GET('/c')
  Future<Factory<Entry>> generic();
}

@RestApi(parser: Parser.MapSerializable)
abstract class Enumerated {
  @GET('/c')
  Future<List<Shade>> shades();
}

/// `fromJson` with one parameter more than type parameters.
class Factory<T> {
  Factory();
  factory Factory.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      Factory();
}

class NotFactory<T> {
  NotFactory();
  factory NotFactory.fromJson(Map<String, dynamic> json, int a, int b) =>
      NotFactory();
}
