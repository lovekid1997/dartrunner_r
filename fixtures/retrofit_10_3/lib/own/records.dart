import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'records.g.dart';

typedef Point = ({int x, int y});

@RestApi(parser: Parser.DartMappable)
abstract class Records {
  @GET('/')
  Future<Point> one();
  @GET('/')
  Future<List<Point>> list();
  @GET('/')
  Future<Map<String, Point>?> map();
  @POST('/')
  Future<void> send(@Body() Point body);
  @POST('/')
  Future<void> maybe(@Body() Point? body);
  @GET('/')
  Future<Map<String, List<Page<Entry>>>> pages();
}
