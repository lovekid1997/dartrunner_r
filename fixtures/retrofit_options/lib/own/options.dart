import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'options.g.dart';

// The original adds `newRequestOptions` to the classes that it builds after
// the first `@DioOptions`, also of other libraries, in an order that changes
// between builds. So this package has one library.

@RestApi()
abstract class Before {
  @GET('/a')
  Future<void> get();
}

@RestApi(baseUrl: 'https://example.com')
abstract class Custom {
  @POST('/c/{id}')
  @Extra({'a': 'b'})
  @Headers({'h': 'i'})
  Future<String> all(
    @Path() int id,
    @Query('q') String q,
    @DioOptions() Options options,
    @Body() Map<String, dynamic> body,
    @CancelRequest() CancelToken cancel,
  );
  @POST('/c')
  @FormUrlEncoded()
  @DioResponseType(ResponseType.plain)
  Future<List<String>> content(@DioOptions() RequestOptions? options);
  @GET('/c')
  Stream<void> nothing(@DioOptions() Object options);
}

/// After a class with `@DioOptions`, every class has the helper.
@RestApi()
abstract class After {
  @GET('/a')
  Future<void> get();
}
