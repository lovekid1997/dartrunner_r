import 'package:retrofit/retrofit.dart';

part 'headers.g.dart';

@RestApi(headers: {'a': 'class', 'b': 1, 'c': 2.0, 'd': true, 'e': null, 'Content-Type': 'text/plain'})
abstract class ClassHeaders {
  @GET('/')
  Future<void> plain();
  @POST('/')
  @Headers({'f': 'method', 'a': 'method'})
  @CacheControl(noCache: true)
  Future<void> more(@Header('b') String b, @Body() String body);
}
