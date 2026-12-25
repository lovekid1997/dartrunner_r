// Progress, response types, bodies, parts and responses.

import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

import 'kinds.dart';
import 'wire.dart';

part 'transfer_api.g.dart';

@RestApi()
abstract class Transfers {
  @POST('/upload')
  Future<String> upload(
    @DioOptions() Options options,
    @Body() Map<String, dynamic> body,
  );

  @POST('/progress')
  Future<String> progress(
    @Body() Map<String, dynamic> body,
    @CancelRequest() CancelToken cancel,
    @SendProgress() ProgressCallback send,
    @ReceiveProgress() ProgressCallback? receive,
  );

  @GET('/progress/cancel')
  Future<void> cancelOnly({@CancelRequest() CancelToken? token});

  @GET('/progress/download')
  Stream<List<int>> download(@ReceiveProgress() ProgressCallback receive);

  @GET('/type/bytes')
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> bytes();

  @GET('/type/stream')
  @DioResponseType(ResponseType.stream)
  Future<dynamic> stream();

  @GET('/type/plain')
  @DioResponseType(ResponseType.plain)
  Future<String> plain();

  @GET('/type/json')
  @DioResponseType(ResponseType.json)
  Future<Wire?> json();

  @POST('/body/file')
  Future<void> fileBody(@Body() File file);

  @POST('/body/form')
  Future<void> formData(@Body() FormData form);

  @POST('/body/list')
  Future<void> builtBody(@Body() BuiltList<Wire> body);

  @POST('/body/strings')
  Future<void> builtStrings(@Body() BuiltList<String> body);

  @POST('/parts/built')
  @MultiPart()
  Future<void> builtParts(
    @Part() BuiltList<String> strings,
    @Part() BuiltList<BuiltMap<String, int>> maps,
    @Part() BuiltMap<String, int> map,
  );

  @POST('/parts/typed')
  @MultiPart()
  Future<void> typedParts(
    @Part(contentType: 'application/json') Wire wire,
    @Part(contentType: 'application/json') Wire? maybe, [
    @Part(contentType: 'application/json') Wire? optional,
  ]);

  @POST('/parts/files')
  @MultiPart()
  Future<void> optionalFiles(
    @Part() String text, [
    @Part() File? a,
    @Part() List<String>? words,
  ]);

  @POST('/parts/map')
  @MultiPart()
  Future<void> onlyMap(@Part() Map<String, dynamic> map);

  @POST('/parts/chunks')
  @MultiPart()
  Future<void> chunks(
    @Part(contentType: 'image/png') List<List<int>> chunks,
    @Part() dynamic any,
  );

//#if enum_parts
  @POST('/parts/enum')
  @MultiPart()
  Future<void> enumParts(@Part() Finish finish, @Part() Finish? maybe);
//#endif

//#if date_parts
  @POST('/parts/time')
  @MultiPart()
  Future<void> times(
    @Part() DateTime time,
    @Part() DateTime? maybe,
    @Part() String text,
  );
//#endif

//#if nullable_files
  @POST('/parts/nullable')
  @MultiPart()
  Future<void> nullableFiles(@Part() File? a, @Part() File required);
//#endif

//#if big_int
  @GET('/numbers/big')
  Future<BigInt> big(@Query('n') BigInt n, @Query('l') Long l);

  @GET('/numbers/bigs')
  Future<List<BigInt>> bigs();
//#endif

  @GET('/numbers/ffi')
  Future<Double> ffi(@Query('d') Double d, @Query('f') Float f);

//#if object
  @GET('/object')
  Future<Object> object();

  @GET('/object/maybe')
  Future<Object?> maybeObject();
//#endif

//#if generic_factory
  @GET('/holder')
  Future<Holder<Wire>> holder();

  @POST('/holder')
  Future<void> sendHolder(@Body() Holder<Wire> body);
//#endif

  @GET('/any')
  Future<dynamic> any();

  @GET('/untyped')
  Future untyped();

  @GET('/wrapped')
  Future<HttpResponse<void>> wrappedVoid();

  @GET('/wrapped/list')
  Future<HttpResponse<List<Wire?>?>> wrappedList();
}

mixin Health {
  @GET('/health')
  Future<String> health();
}

@RestApi()
abstract class Tenants<S> with Health {
  Tenants._(this.tenant, this.region);
  factory Tenants(Dio dio) => throw UnimplementedError();

  final int tenant;
  final String region;

  @POST('/tenant')
  Future<void> send<T>(@Body() T body);
}
