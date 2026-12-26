import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'compute_extras.g.dart';

@RestApi(parser: Parser.FlutterCompute)
abstract class ComputeExtras {
  @POST('/')
  Future<void> child(@Body() Child? body, @BodyExtra('a') int a, @BodyExtra('e', expand: true) Entry e);
}
