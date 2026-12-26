import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'parts.g.dart';

@RestApi()
abstract class Parts {
  @POST('/files')
  @MultiPart()
  Future<void> files(
    @Part() File a,
    @Part(name: 'renamed', fileName: 'x.png', contentType: 'image/png') File b,
    @Part() File? c, [
    @Part() File? d,
  ]);
  @POST('/bytes')
  @MultiPart()
  Future<void> bytes(
    @Part() List<int> a,
    @Part(fileName: 'b', contentType: 'image/png') List<int> b,
    @Part() List<List<int>> c,
    @Part(fileName: 'd', contentType: 'image/png') List<List<int>> d,
  );
  @POST('/lists')
  @MultiPart()
  Future<void> lists(
    @Part() List<File> a,
    @Part(contentType: 'image/png') List<File>? b,
    @Part() List<MultipartFile> c,
    @Part() List<MultipartFile>? d,
    @Part() List<String> e,
    @Part() List<int>? f,
    @Part() List<double?> g,
    @Part() List<Map<String, int>> j,
    @Part() List<Entry> k,
  );
  @POST('/values')
  @MultiPart()
  Future<void> values(
    @Part() Shade a,
    @Part() Shade? b,
    @Part() Tone c,
    @Part() Tone? d,
    @Part() String e,
    @Part() int? f,
    @Part() Map<String, int> g,
    @Part() Entry h,
    @Part(contentType: 'application/json') Entry? i, {
    @Part(contentType: 'application/json') Entry? j,
    @Part() bool k = true,
  });
  @POST('/map')
  @MultiPart()
  Future<void> map(@Part() Map<String, dynamic> map);
}
