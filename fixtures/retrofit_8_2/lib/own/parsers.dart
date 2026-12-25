import 'package:built_collection/built_collection.dart';
import 'package:retrofit/retrofit.dart';

import 'annotation_models.dart';
import 'proto.dart';

part 'parsers.g.dart';

@RestApi(parser: Parser.MapSerializable)
abstract class Mapped {
  @GET('/m')
  Future<Entry> one(
    @Query('a') Entry a,
    @Query('b') Entry? b,
    @Query('t') DateTime t,
    @Query('s') Shade s,
    @Queries() Entry c,
    @Queries() Entry? d,
  );
  @GET('/m')
  Future<Entry?> maybe();
  @POST('/m')
  Future<void> message(@Body() Note body);
  @GET('/m')
  Future<List<Entry>> list();
  @GET('/m')
  Future<List<Entry?>?> maybeList();
  @GET('/m')
  Future<List<Shade>> shades();
  @GET('/m')
  Future<Map<String, Entry>> map();
  @GET('/m')
  Future<Map<String, List<Entry>>?> groups();
  @GET('/m')
  Future<Map<String, int>> counts();
  @GET('/m')
  Future<Holder<Entry>> holder();
  @GET('/m')
  Future<Shade> shade();
  @POST('/m')
  Future<void> body(@Body(nullToAbsent: true) Mappable body);
  @POST('/m')
  Future<void> maybeBody(@Body() Mappable? body);
  @POST('/m')
  Future<void> withoutToMap(@Body() Entry body);
  @POST('/m')
  Future<void> bodies(@Body() List<Mappable> body);
  @POST('/m')
  @MultiPart()
  Future<void> parts(@Part() Shade shade, @Part() Empty empty);
}

@RestApi(parser: Parser.DartJsonMapper)
abstract class Mirrored {
  @GET('/j')
  Future<Entry> one(
    @Query('a') Entry a,
    @Query('t') DateTime? t,
    @Query('s') Shade s,
    @Queries() Entry c,
    @Queries() Entry? d,
  );
  @GET('/j')
  Future<Entry?> maybe();
  @GET('/j')
  Future<List<Entry>> list();
  @GET('/j')
  Future<List<Entry?>?> maybeList();
  @GET('/j')
  Future<Map<String, Entry>> map();
  @GET('/j')
  Future<Map<String, List<Entry>>> groups();
  @GET('/j')
  Future<Holder<Entry>> holder();
  @POST('/j')
  Future<void> body(@Body(nullToAbsent: true) Entry body);
  @POST('/j')
  Future<void> maybeBody(@Body() Entry? body);
  @POST('/j')
  Future<void> withoutToJson(@Body() Empty body);
  @POST('/j')
  Future<void> bodies(@Body() List<Entry> body);
  @POST('/j')
  Future<void> holderBody(@Body() Holder<Entry> body);
}

@RestApi(parser: Parser.FlutterCompute)
abstract class Computed {
  @GET('/f')
  Future<Entry> one(
    @Query('a') Entry a,
    @Query('b') Entry? b,
    @Query('t') DateTime t,
    @Queries() Entry c,
    @Queries() Entry? d,
  );
  @GET('/f')
  Future<Entry?> maybe();
  @GET('/f')
  Future<List<Entry>> list();
  @GET('/f')
  Future<List<Entry>?> maybeList();
  @GET('/f')
  Future<List<String>> strings();
  @GET('/f')
  Future<BuiltList<Entry>> builtList();
  @GET('/f')
  Future<Map<String, Entry>> map();
  @GET('/f')
  Future<Map<String, Entry>?> maybeMap();
  @GET('/f')
  Future<Map<String, List<Entry>>> groups();
  @GET('/f')
  Future<Map<String, List<Entry>>?> maybeGroups();
  @GET('/f')
  Future<Map<String, int>> counts();
  @GET('/f')
  Future<Holder<Entry>> holder();
  @GET('/f')
  Future<Holder<Holder<Entry>>> holderHolder();
  @POST('/f')
  Future<void> body(@Body(nullToAbsent: true) Entry body);
  @POST('/f')
  Future<void> maybeBody(@Body() Entry? body);
  @POST('/f')
  Future<void> withoutSerializer(@Body() Mappable body);
  @POST('/f')
  Future<void> wrongSerializer(@Body() Empty body);
  @POST('/f')
  Future<void> serializerElsewhere(@Body() Remote body);
  @POST('/f')
  Future<void> bodies(@Body() List<Entry> body);
  @POST('/f')
  Future<void> maybeBodies(@Body() List<Entry>? body);
  @POST('/f')
  Future<void> mapBody(@Body() Map<String, dynamic> body);
  @POST('/f')
  @MultiPart()
  Future<void> parts(@Part() Empty empty, @Part() List<Empty> empties);
}

Map<String, dynamic> serializeRemote(Remote value) => {};
