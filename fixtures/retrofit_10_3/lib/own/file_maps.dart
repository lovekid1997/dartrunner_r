import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'file_maps.g.dart';

@RestApi()
abstract class FileMaps {
  @POST('/')
  @MultiPart()
  Future<void> files(@Part() Map<String, File> files);
  @POST('/')
  @MultiPart()
  Future<void> parts(@Part() Map<String, MultipartFile>? files);
  @POST('/')
  @MultiPart()
  Future<void> bytes(@Part() Map<String, List<int>> files);
  @POST('/')
  @MultiPart()
  Future<void> two(@Part() Map<String, File> files, @Part() String name);
}
