import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'voids.g.dart';

@RestApi()
abstract class Voids {
  @GET('/r')
  Future<Holder<void>> nothing();
}
