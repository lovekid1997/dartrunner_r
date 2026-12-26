import 'package:retrofit/retrofit.dart';

part 'record_bodies.g.dart';

typedef Spot = ({int x, int y});

@RestApi(parser: Parser.DartMappable)
abstract class RecordBodies {
  @GET('/')
  Future<Spot> one();
  @GET('/')
  Future<List<Spot>> list();
  @POST('/')
  Future<void> send(@Body() Spot body);
  @POST('/')
  Future<void> maybe(@Body() Spot? body);
}
