import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:http_parser/http_parser.dart';
import 'package:retrofit/retrofit.dart';

import 'models.dart';
import 'paths.dart' as p;

part 'api.g.dart';

@RestApi(baseUrl: "https://example.com/it's/")
abstract class Api {
  factory Api(Dio dio, {String baseUrl}) = _Api;

  // Paths and queries.
  @GET(p.Paths.items)
  Future<List<Item>> items(@Query(p.pageKey) int page, @Query('q') String? q);
  @GET(p.Paths.item)
  Future<Item?> item(@Path() String id, @Path('unknown') int other);
  @DELETE('${p.Paths.items}/{id}/{color}/{id}')
  Future<void> remove(@Path('id') int itemId, @Path() Color color);
  @GET('/q')
  Future<HttpResponse<Item>> queries(
    @Query('from') DateTime from,
    @Query('to') DateTime? to,
    @Query('color') Color color,
    @Query('list') List<String>? list,
    @Query('map') Map<String, int> map,
    @Query('item') Item item,
    @Query('maybe') Item? maybe,
    @Query('any') num any, {
    @Queries() Map<String, dynamic>? more,
    @Queries() Item? itemQueries,
    @Queries() required Map<String, dynamic> rest,
  });
  @PATCH('/defaults')
  Future<void> defaults([
    @Query('a') int a = 1,
    @Query('b') String b = 'x',
    @Query('c') List<int> c = const [1, 2],
  ]);
  @PUT('/named')
  Future<bool> named({
    @Query('a') required int a,
    @Query('b') bool b = false,
    @Query('c') dynamic c,
    String? notAnnotated,
  });
  Future<void> notARequest();

  // Bodies.
  @POST('/b')
  Future<void> bodyMap(@Body() Map<String, dynamic>? body);
  @POST('/b')
  Future<void> bodyAlias(@Body(nullToAbsent: true) Json body);
  @POST('/b')
  Future<void> bodyItem(@Body(nullToAbsent: true) Item? body);
  @POST('/b')
  Future<void> bodyInherited(@Body() SpecialItem body);
  @POST('/b')
  Future<void> bodyFrozen(@Body() FrozenItem body);
  @POST('/b')
  Future<void> bodyFrozenList(@Body() List<FrozenItem> body);
  @POST('/b')
  Future<void> bodyStrings(@Body() List<String> body);
  @POST('/b')
  Future<void> bodyDynamic(@Body() dynamic body);
  @POST('/b')
  Future<void> bodyEnum(@Body() Color body);
  @POST('/b')
  Future<void> bodyEnumWithJson(@Body() Size body);
  @POST('/b')
  Future<void> bodyMixin(@Body() Jsonable body);
  @POST('/b')
  Future<void> bodyFile(@Body() File body);
  @POST('/b')
  Future<void> bodyForm(@Body() FormData body);
  @POST('/b')
  Future<void> bodyEnvelope(@Body() Envelope<Item> body);
  @POST('/b')
  Future<void> bodyEnvelopeNullable(@Body() Envelope<List<Item>>? body);
  @POST('/b')
  Future<void> bodyPair(@Body() Pair<Item, String> body);
  @POST('/b')
  Future<void> bodyNested(@Body() Envelope<Envelope<List<int>>> body);
  @POST('/b')
  Future<void> bodyBox(@Body() Envelope<Box<int>> body);
  @POST('/b')
  Future<void> bodyListNested(@Body() Envelope<List<Envelope<Item>>> body);
  @POST('/f')
  Future<Item> oneField(@Field() String name);
  @POST('/f')
  Future<Item> fields(
    @Field("it's") String name,
    @Field('age') int? age,
    @Field() List<Color> colors,
  );

  // Parts.
  @POST('/p')
  @MultiPart()
  Future<Item> file(@Part(contentType: 'image/png') File file);
  @POST('/p')
  @MultiPart()
  Future<Item> files({
    @Part(name: 'one', fileName: 'one.png') File? one,
    @Part(contentType: 'image/png') required List<File> many,
    @Part() List<File>? maybe,
    @Part(name: 'uploads') List<MultipartFile>? uploads,
  });
  @POST('/p')
  Future<void> bytes(
    @Part(fileName: 'a.bin') List<int> bytes,
    @Part(contentType: 'image/png') List<List<int>> chunks, [
    @Part() List<int>? optional,
  ]);
  @POST('/p')
  Future<void> parts(
    @Part() String text,
    @Part() String? maybeText,
    @Part(name: 'n') int number,
    @Part() double? maybeNumber,
    @Part() List<String> strings,
    @Part() List<int?>? maybeInts,
    @Part() List<String>? maybeStrings,
    @Part() List<Map<String, dynamic>> maps,
    @Part() Map<String, int> map,
    @Part() Item item,
    @Part() Item? maybeItem,
    @Part() List<Item> items,
    @Part() Color color,
    @Part() dynamic any,
  );
  @POST('/p')
  Future<void> partMap(@Part() Map<String, dynamic> map);
  @POST('/p/{id}')
  Future<void> partSecondMap(@Path() String id, @Part() Json map);

  // Responses.
  @GET('/r')
  Future<dynamic> any();
  @GET('/r')
  Future untyped();
  @GET('/r')
  Future<HttpResponse<void>> wrappedVoid();
  @GET('/r')
  Future<HttpResponse<List<Item?>?>> wrappedList();
  @GET('/r')
  Future<List<int?>> nullableInts();
  @GET('/r')
  Future<List<List<Item>>> nested();
  @GET('/r')
  Future<Map<String, int>?> counts();
  @GET('/r')
  Future<Map<String, dynamic>> json();
  @GET('/r')
  Future<Map<String, List<Item>>> grouped();
  @GET('/r')
  Future<double> number();
  @GET('/r')
  Future<Color?> color();
  @GET('/r')
  Future<FrozenItem> frozen();
  @GET('/r')
  Stream<HttpResponse<String>> stream();
  @GET('/r')
  Stream<void> streamVoid();
  @GET('/r')
  Future<Envelope<Item>> envelope();
  @GET('/r')
  Future<Envelope<Item?>?> envelopeNullable();
  @GET('/r')
  Future<Envelope<List<Item>>> envelopeList();
  @GET('/r')
  Future<Envelope<List<String>>> envelopeStrings();
  @GET('/r')
  Future<Envelope<List<dynamic>>> envelopeAnyList();
  @GET('/r')
  Future<Envelope<List<Envelope<Item>>>> envelopeDeep();
  @GET('/r')
  Future<Envelope<Pair<int?, List<Item>>>> envelopePair();
  @GET('/r')
  Future<Pair<Envelope<String>, Box<Item>>> pair();
  @GET('/r')
  Future<Box<Item>> box();
  @POST('/t')
  Future<T> generic<T extends Object>(@Body() T body);
}

mixin Shared {
  @GET('/shared')
  Future<String> shared();
}

@RestApi()
abstract class WithParent<T> with Shared {
  WithParent._(this.a, {this.b, required this.c});
  WithParent.other(this.a, [this.b = 2]) : c = 0;
  factory WithParent(Dio dio) => throw UnimplementedError();

  final int a;
  final int? b;
  final int c;

  @GET('/own')
  Future<List<Map<String, int>>> own();

  Future<int> helper() async => a;
}
