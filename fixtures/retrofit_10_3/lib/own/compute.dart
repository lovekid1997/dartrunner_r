import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'compute.g.dart';

Map<String, dynamic> serializeEntry(Entry value) => {};

@RestApi(parser: Parser.FlutterCompute)
abstract class Compute {
  @GET('/')
  Future<Entry> one();
  @GET('/')
  Future<Map<String, Entry>> map();
  @GET('/')
  Future<Map<String, List<Entry>>> lists();
  @POST('/')
  Future<void> send(@Body() Entry body);
  @POST('/')
  Future<void> list(@Body() List<Entry> body);
  @POST('/')
  Future<void> maybeList(@Body() List<Entry>? body);
  @POST('/')
  Future<void> child(@Body() Child body);
  @POST('/')
  Future<void> maybeChild(@Body(nullToAbsent: true) Child? body);
  @POST('/')
  Future<void> plain(@Body() Plain body);
}
