import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'mappable.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class Mappable {
  @GET('/')
  Future<Entry> one();
  @GET('/')
  Future<Entry?> maybe();
  @GET('/')
  Future<List<Entry>> list();
  @GET('/')
  Future<Map<String, Entry>> map();
  @GET('/')
  Future<Map<String, List<Entry>>> lists();
  @POST('/')
  Future<void> send(@Body() Entry entry, @BodyExtra('a') int a);
  @POST('/')
  Future<void> sendMaybe(@Body(nullToAbsent: true) Entry? entry);
  @POST('/')
  Future<void> sendList(@Body() List<Entry>? entry);
  @GET('/')
  Future<void> query(@Query('a') Entry a, @Query('b') Entry? b, @Queries() Entry c, @Extras() Entry d);
}

@RestApi()
abstract class Dates {
  @POST('/')
  @MultiPart()
  Future<void> send(@Part() DateTime a, @Part() DateTime? b, @Part() Inherited c);
  @GET('/{c}')
  Future<void> query(@Query('c') Inherited c, @Path('c') Inherited path);
}
