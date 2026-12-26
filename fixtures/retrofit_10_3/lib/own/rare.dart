import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'rare.g.dart';

@RestApi()
abstract class Rare {
  @POST('/') Future<void> m1(@Body() dynamic a);
  @POST('/') Future<void> m2(@Body() Duration a);
  @POST('/') Future<void> m3(@Body() Never? a);
  @POST('/') Future<void> m4(@Body() Object a);
  @POST('/') Future<void> m5(@Body() Shade a);
  @POST('/') Future<void> m6(@Body() Set<int> a);
  @POST('/') Future<void> m7<T>(@Body() T a);
  @POST('/') Future<void> m8(@Body() Uint8List a);
  @GET('/{a-b}') Future<void> m9(@Path('a-b') String a, @Query("it's") String b, @Header('x\\y') String c, @Query('q\n"') int d);
  @GET('/') Future<void> m10(@DioOptions() Options o, @DioOptions() Options? p);
  @GET('/') @DioResponseType(ResponseType.stream) @MultiPart() Stream<String> m11(@DioOptions() Options o);
  @POST('/') @MultiPart() Future<void> m12(@Part() dynamic r);
  @POST('/') @MultiPart() Future<void> m13(@Part() Id d);
  @POST('/') @MultiPart() Future<void> m14(@Part() Name d);
  @POST('/') @MultiPart() Future<void> m15(@Part() Never? d);
  @POST('/') @MultiPart() Future<void> m16(@Part() Object b);
  @POST('/') @MultiPart() Future<void> m17(@Part() List<Object> d);
  @POST('/') @MultiPart() Future<void> m18(@Part() (int, int) d);
  @GET('/') Future<void> m19<T>(@Query('a') (int, int) a, @Query('b') void Function()? b, @Query('c') dynamic c, @Query('d') T d, @Query('e') T? e, @Query('f') FutureOr<int> f, @Queries() dynamic g);
  @GET('/') Future<DateTime> m20();
  @GET('/') Future<List<List<int>>> m21();
  @GET('/') Future<Future<int>> m22();
  @GET('/') Future<Holder<Map<String, Entry>>> m23();
  @GET('/') Future<HttpResponse<List<Entry>?>> m24();
  @GET('/') Future<HttpResponse> m25();
  @GET('/') Future<Holder<Entry?>?> m26();
  @GET('/') Future<HttpResponse<Uint8List?>> m27();
  @GET('/') Future<List<DateTime>> m28();
  @GET('/') Future<List<int?>?> m29();
  @GET('/') Future<List<List<Entry>>> m30();
  @GET('/') Future<List<Map<String, int>>> m31();
  @GET('/') Future<List<Uint8List>> m32();
  @GET('/') Future<Map<String, dynamic>> m33();
  @GET('/') Future<Map<String, Map<String, int>>> m34();
  @GET('/') Future<Map<String, Uint8List>> m35();
  @GET('/') Future<Map> m36();
  @GET('/') Future<Null> m37();
  @GET('/') Future<Never> m38();
  @GET('/') Future<Holder<Page<Entry>>> m39();
  @GET('/') Future<(int, int)> m40();
  @GET('/') Future<Set<int>> m41();
  @GET('/') Future<Shade?> m42();
}
