import 'dart:io';

import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'part_map.g.dart';

@RestApi()
abstract class PartMaps {
  @POST('/files')
  @MultiPart()
  Future<void> files(
    @Part() File a,
    @Part(name: 'renamed', fileName: 'x.png', contentType: 'image/png') File b,
    @Part() File? c,
    @PartMap() Map<String, dynamic>? info, [
    @Part() File? d,
  ]);
  @POST('/bytes')
  @MultiPart()
  Future<void> bytes(
    @Part() List<int> a,
    @Part(fileName: 'b', contentType: 'image/png') List<int> b,
    @Part() List<List<int>> c,
    @Part(fileName: 'd', contentType: 'image/png') List<List<int>> d,
    @Part() List<File> e,
    @Part(contentType: 'image/png') List<File>? f,
    @PartMap() Map<String, dynamic> info, [
    @Part() List<int> g = const [1],
  ]);
  @POST('/values')
  @MultiPart()
  Future<void> values(
    @PartMap() Map<String, dynamic>? info,
    @Part() Entry a,
    @Part(contentType: 'application/json') Entry? b,
    @Part() String c, {
    @Part(contentType: 'application/json') Entry? d,
  });
}
