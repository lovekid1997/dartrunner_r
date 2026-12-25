// Methods, headers, cache control, forms and dio options.
//
// Every retrofit library of this package has `@DioOptions` in its first class:
// after the first one, the original adds a helper to all later classes, also
// of other libraries, in an order that can change between builds.

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'kinds.dart';
import 'lookup.dart';

part 'requests_api.g.dart';

@RestApi(baseUrl: 'https://books.example.com/v2')
abstract class Requests {
  @POST('/options/{id}')
  @Extra({'source': 'options'})
  @Headers({'x-kind': format})
  Future<String> withOptions(
    @Path() int id,
    @Query('q') String q,
    @DioOptions() Options options,
    @Body() Map<String, dynamic> body,
    @CancelRequest() CancelToken cancel,
  );

  @POST('/options/form')
  @FormUrlEncoded()
  @DioResponseType(ResponseType.plain)
  Future<List<String>> formOptions(@DioOptions() RequestOptions? options);

  @GET('/options/stream')
  Stream<void> streamOptions(@DioOptions() Object options);

  @HEAD('/head/{id}')
  Future<void> head(@Path() int id);

  @OPTIONS('/options')
  Future<void> options();

  @Method('TRACE', '/trace')
  Future<void> trace();

  @Method(HttpMethod.PATCH, '/constant')
  Future<void> constant();

  @Lookup('/lookup/sub')
  Future<void> subclass();

  @lookup
  Future<void> topLevel();

  @POST('/no-body')
  @NoBody()
  Future<void> noBody();

  @GET('/headers')
  @Headers({
    'a': 'b',
    'quote': "it's 5\n",
    'int': 2,
    'double': 1.5,
    'whole': 3.0,
    'bool': true,
    'none': null,
    'list': ['x'],
    'repeated': 'first',
  })
  @Headers({'repeated': 'second', 'more': format})
  Future<void> manyHeaders();

  @GET('/headers/parameters')
  Future<void> headerParameters(
    @Header('x-id') String id,
    @Header('x-trace') String? trace, {
    @Header('x-count') int count = 1,
    @Header('x-extra') required String extra,
  });

  @POST('/headers/content')
  @Headers({'Content-Type': 'text/plain'})
  Future<void> contentType(@Body() String body);

  @POST('/headers/parameter')
  Future<void> contentTypeParameter(@Header('content-type') String type);

  @POST('/form')
  @Headers({'content-type': 'text/plain', 'CONTENT-TYPE': 'text/html'})
  @FormUrlEncoded()
  Future<void> form(@Field() String name, @Field('other') int? other);

  @POST('/form/empty')
  @FormUrlEncoded()
  Future<void> emptyForm();

  @GET('/cache/all')
  @CacheControl(
    maxAge: 1,
    maxStale: 2,
    minFresh: 3,
    noCache: true,
    noStore: true,
    noTransform: true,
    onlyIfCached: true,
    other: ['public', 'immutable'],
  )
  Future<void> cacheAll();

  @GET('/cache/one')
  @CacheControl(noStore: true, other: [''])
  Future<void> cacheOne();

  @GET('/cache/none')
  @CacheControl()
  Future<void> cacheNothing();

  @GET('/cache/header')
  @Headers({'cache-control': 'mine'})
  @CacheControl(noCache: true)
  Future<void> cacheOfHeaders();

  @GET('/kinds/{finish}/{tone}')
  Future<void> paths(@Path() Finish finish, @Path() Tone tone);

  @GET('/kinds')
  Future<void> queries(
    @Query('tone') Tone tone,
//#if return_enum
    @Query('finish') Finish finish,
    @Query('maybe') Finish? maybe,
    @Query('time') DateTime? time,
    @Query('now') DateTime now,
//#endif
  );

  @GET('/kinds/parsed')
  Future<Parsed> parsed();

  @GET('/kinds/parsed/all')
  Future<List<Parsed>> allParsed();

//#if return_enum
  @GET('/kinds/finish')
  Future<Finish> finish();

  @GET('/kinds/finish/maybe')
  Future<Finish?> maybeFinish();
//#endif
}
