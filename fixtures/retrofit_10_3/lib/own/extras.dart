import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'extras.g.dart';

@RestApi()
abstract class BodyExtras {
  @POST('/')
  Future<void> alone(@BodyExtra('a') int a, @BodyExtra('b') String? b);
  @POST('/')
  Future<void> expanded(@BodyExtra('e', expand: true) Entry e, @BodyExtra('f', expand: true) Entry? f);
  @POST('/')
  Future<void> both(@Body() Entry body, @BodyExtra('a') int a, @BodyExtra('e', expand: true) Entry e);
  @POST('/')
  Future<void> withMap(@Body() Map<String, dynamic> body, @BodyExtra('a') int a, @BodyExtra('e', expand: true) Entry e);
  @POST('/')
  Future<void> withHolder(@BodyExtra('h', expand: true) Holder<Entry>? h);
  @POST('/')
  @PreventNullToAbsent()
  Future<void> keeps(@BodyExtra('a') int? a);
  @POST('/')
  Future<void> withString(@Body() String body, @BodyExtra('a') int? a);
}

@RestApi(parser: Parser.MapSerializable)
abstract class MapExtras {
  @POST('/')
  Future<void> both(@Body() Entry body, @BodyExtra('a') int a, @BodyExtra('e', expand: true) Entry e);
  @GET('/')
  Future<Map<String, Entry>> map(@Queries() Entry? entry);
  @GET('/')
  Future<Map<String, List<Entry>>> lists();
}
