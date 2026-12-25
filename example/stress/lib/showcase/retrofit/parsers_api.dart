// The parsers other than json_serializable.

import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'kinds.dart';
import 'wire.dart';

part 'parsers_api.g.dart';

@RestApi(parser: Parser.MapSerializable)
abstract class Mapped {
  @GET('/mapped')
  Future<Wire> one(
    @DioOptions() Options options,
    @Query('a') Wire a,
    @Query('b') Wire? b,
    @Queries() Wire c,
    @Queries() Wire? d,
  );

  @GET('/mapped/maybe')
  Future<Wire?> maybe();

  @GET('/mapped/list')
  Future<List<Wire>> list();

  @GET('/mapped/map')
  Future<Map<String, Wire>> map();

  @GET('/mapped/groups')
  Future<Map<String, List<Wire>>> groups();

  @GET('/mapped/counts')
  Future<Map<String, int>> counts();

  @POST('/mapped/body')
  Future<void> body(@Body(nullToAbsent: true) Mappable body);

  @POST('/mapped/bodies')
  Future<void> bodies(@Body() List<Mappable> body);

  @POST('/mapped/parts')
  @MultiPart()
  Future<void> parts(@Part() Wire wire, @Part() Empty empty);
}

@RestApi(parser: Parser.DartJsonMapper)
abstract class Mirrored {
  @GET('/mirrored')
  Future<Wire> one(@Query('a') Wire a, @Query('f') Finish finish);

  @GET('/mirrored/maybe')
  Future<Wire?> maybe();

  @GET('/mirrored/list')
  Future<List<Wire>> list();

  @GET('/mirrored/map')
  Future<Map<String, Wire>> map();

  @GET('/mirrored/groups')
  Future<Map<String, List<Wire>>> groups();

  @POST('/mirrored/body')
  Future<void> body(@Body(nullToAbsent: true) Wire body);

  @POST('/mirrored/empty')
  Future<void> empty(@Body() Empty body);

  @POST('/mirrored/bodies')
  Future<void> bodies(@Body() List<Wire> body);
}

@RestApi(parser: Parser.FlutterCompute)
abstract class Computed {
  @GET('/computed')
  Future<Wire> one(@Query('a') Wire a, @Queries() Wire c);

  @GET('/computed/maybe')
  Future<Wire?> maybe();

  @GET('/computed/list')
  Future<List<Wire>> list();

  @GET('/computed/list/maybe')
  Future<List<Wire>?> maybeList();

  @GET('/computed/strings')
  Future<List<String>> strings();

  @GET('/computed/map')
  Future<Map<String, Wire>> map();

  @GET('/computed/map/maybe')
  Future<Map<String, Wire>?> maybeMap();

  @GET('/computed/groups')
  Future<Map<String, List<Wire>>> groups();

//#if generic_factory
  @GET('/computed/holder')
  Future<Holder<Wire>> holder();
//#endif

  @POST('/computed/body')
  Future<void> body(@Body(nullToAbsent: true) Wire body);

  @POST('/computed/body/maybe')
  Future<void> maybeBody(@Body() Wire? body);

  @POST('/computed/body/plain')
  Future<void> withoutSerializer(@Body() Mappable body);

  @POST('/computed/bodies')
  Future<void> bodies(@Body() List<Wire> body);

  @POST('/computed/parts')
  @MultiPart()
  Future<void> parts(@Part() Empty empty, @Part() List<Empty> empties);
}
