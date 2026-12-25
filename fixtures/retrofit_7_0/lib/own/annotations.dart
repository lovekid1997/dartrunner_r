import 'dart:ffi';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'annotation_models.dart';
import 'annotation_markers.dart';

part 'annotations.g.dart';

@RestApi()
abstract class Verbs {
  @HEAD('/head/{id}')
  Future<void> head(@Path() int id);
  @OPTIONS('/options')
  Future<void> options();
  @Method('TRACE', '/trace')
  Future<void> trace();
  @Method(HttpMethod.PATCH, '/constant')
  Future<void> constant();
  @Lookup('/sub')
  Future<void> subclass();
  @lookup
  Future<void> topLevel();
  @GET('/first')
  @POST('/second')
  Future<void> twoVerbs();
}

@RestApi()
abstract class Heads {
  @GET('/h')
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
  @Headers({'repeated': 'second', 'more': kind})
  Future<void> many();
  @GET('/h')
  @Headers()
  Future<void> none();
  @GET('/h')
  Future<void> parameters(
    @Header('x-id') String id,
    @Header('x-trace') String? trace, {
    @Header('x-count') int count = 1,
    @Header('x-extra') required String extra,
  });
  @POST('/h')
  @Headers({'Content-Type': 'text/plain'})
  Future<void> contentType(@Body() String body);
  @POST('/h')
  Future<void> contentTypeParameter(@Header('content-type') String type);
  @POST('/h')
  @Headers({'content-type': 'text/plain', 'CONTENT-TYPE': 'text/html'})
  @FormUrlEncoded()
  Future<void> form(@Field() String name, @Field('other') int? other);
  @POST('/h')
  @FormUrlEncoded()
  Future<void> formWithoutFields();
  @GET('/h')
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
  @GET('/h')
  @CacheControl(noStore: true, other: [''])
  Future<void> cacheOne();
  @GET('/h')
  @CacheControl()
  Future<void> cacheNothing();
  @GET('/h')
  @Headers({'cache-control': 'mine'})
  @CacheControl(noCache: true)
  Future<void> cacheOfHeaders();
}

@RestApi()
abstract class Extras1 {
  @GET('/e')
  @Extra({})
  Future<void> empty();
  @GET('/e')
  @Extra({
    'text': 'a',
    'int': 1,
    'double': 2.5,
    'bool': false,
    'list': <String>[],
    'map': <String, int>{},
    'set': <int>{},
    'symbol': #name,
    'color': Shade.dark,
    'object': Marker(),
    'positional': Marker.of(1, label: 'one', tags: ['a', 'b'], shade: Shade.light),
    'nested': Marker.of(2, inner: Marker(), numbers: {'a': 1.0, 'b': 2.0}),
    'constant': kind,
  })
  Future<void> values();
  @GET('/e')
  @Extra({'a': 1, 'b': 2})
  @Extra({'a': 3})
  Future<void> merged();
}

@RestApi()
abstract class Progress {
  @POST('/p')
  Future<String> upload(
    @Body() Map<String, dynamic> body,
    @CancelRequest() CancelToken cancel,
    @SendProgress() ProgressCallback send,
    @ReceiveProgress() ProgressCallback? receive,
  );
  @GET('/p')
  Future<void> cancelOnly({@CancelRequest() CancelToken? token});
  @GET('/p')
  Stream<List<int>> download(@ReceiveProgress() ProgressCallback receive);
}

@RestApi()
abstract class Responses {
  @GET('/r')
  @DioResponseType(ResponseType.bytes)
  Future<List<int>> bytes();
  @GET('/r')
  @DioResponseType(ResponseType.stream)
  Future<HttpResponse<ResponseBody>> body();
  @GET('/r')
  @DioResponseType(ResponseType.plain)
  Future<String> plain();
  @GET('/r')
  @DioResponseType(ResponseType.json)
  @MultiPart()
  @Headers({'Content-Type': 'text/plain'})
  Future<ResponseBody?> json();
  @GET('/r')
  Future<Object> object();
  @GET('/r')
  Future<Object?> maybeObject();
  @GET('/r')
  Future<BigInt> big();
  @GET('/r')
  Future<List<BigInt>> bigs(@Query('n') BigInt n, @Query('l') Long l);
  @GET('/r')
  Future<Double> ffi(@Query('d') Double d, @Query('f') Float f);
  @GET('/r')
  Future<BuiltList<Entry>> builtList();
  @GET('/r')
  Future<BuiltList<String?>?> builtStrings();
  @GET('/r')
  Future<BuiltMap<String, Entry>> builtMap();
  @GET('/r')
  Future<BuiltMap<String, int>?> builtCounts();
  @GET('/r')
  Future<BuiltMap<String, BuiltList<Entry>>> builtGroups();
  @GET('/r')
  Future<Holder<BuiltList<Entry>>> builtHolder();
  @POST('/r')
  Future<void> sendBuilt(@Body() BuiltList<Entry> body);
  @POST('/r')
  Future<void> sendBuiltStrings(@Body() BuiltList<String> body);
  @POST('/r')
  Future<void> sendHolder(@Body() Holder<BuiltList<Entry>> body);
  @POST('/r')
  Future<void> builtQuery(
    @Query('a') BuiltList<int> a,
    @Query('b') BuiltMap<String, int>? b,
  );
  @POST('/r')
  @MultiPart()
  Future<void> builtParts(
    @Part() BuiltList<String> strings,
    @Part() BuiltList<BuiltMap<String, int>> maps,
    @Part() BuiltMap<String, int> map,
  );
  @POST('/r')
  @MultiPart()
  Future<void> typedParts(
    @Part(contentType: 'application/json') Entry entry,
    @Part(contentType: 'application/json') Entry? maybeEntry, [
    @Part(contentType: 'application/json') Entry? optional,
  ]);
  @POST('/r')
  @MultiPart()
  Future<void> enumParts(
    @Part() Shade shade,
    @Part() Shade? maybe,
  );
  @POST('/r')
  @MultiPart()
  Future<void> optionalFiles(
    @Part() File? a, [
    @Part() File? b,
    @Part() List<int?>? numbers,
  ]);
}

@RestApi()
abstract class Enums {
  @GET('/n/{plain}/{named}')
  Future<void> paths(@Path() Shade plain, @Path() Tone named);
  @GET('/n')
  Future<void> queries(
    @Query('plain') Shade plain,
    @Query('maybe') Shade? maybe,
    @Query('named') Tone named,
    @Query('time') DateTime? time,
    @Query('now') DateTime now,
  );
  @GET('/n')
  Future<Shade> plain();
  @GET('/n')
  Future<Tone> named();
  @GET('/n')
  Future<Parsed> parsed();
  @GET('/n')
  Future<List<Shade>> plains();
  @GET('/n')
  Future<List<Shade?>?> maybePlains();
  @POST('/n')
  Future<void> mapBody(@Body(nullToAbsent: true) Map<String, dynamic>? body);
}

@RestApi(parser: Parser.JsonSerializable)
abstract class Ignored {
  @GET('/i')
  Future<void> get(String plain);
}

/// Before 8.0.0 the original does not know the annotation.
@RestApi()
abstract class Present {
  @GET('/n')
  @PreventNullToAbsent()
  Future<void> query(@Query('a') String? a, @Header('b') String? b);
}
