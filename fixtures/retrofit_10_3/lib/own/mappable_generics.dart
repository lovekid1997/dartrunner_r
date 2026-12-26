import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'mappable_generics.g.dart';

@RestApi(parser: Parser.DartMappable)
abstract class MappableGenerics {
  @GET('/')
  Future<Page<Entry>> page();
  @GET('/')
  Future<List<Page<Entry>>> pages();
}
