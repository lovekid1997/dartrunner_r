import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'extension_types.g.dart';

@RestApi()
abstract class ExtensionTypes {
  @GET('/')
  Future<void> extensions(
    @Query('a') Id a,
    @Query('b') Id? b,
    @Query('c') Name c,
    @Query('d') Name? d,
    @Query('e') Boxed? e,
    @Query('f') Numbers f,
    @Queries() Boxed g,
    @Queries() Name? h,
  );
}
