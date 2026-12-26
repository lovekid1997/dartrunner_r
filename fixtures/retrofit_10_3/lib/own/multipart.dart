import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'multipart.g.dart';

@RestApi()
abstract class Multipart {
  @POST('/')
  @MultiPart()
  Future<void> send(
    @Part() MultipartFile a,
    @Part(name: 'renamed') MultipartFile? b, [
    @Part() MultipartFile? c,
  ]);
}
