import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'class_constants.g.dart';

const shadowed = Query('library');

/// Annotations that are constants of the class itself.
@RestApi()
abstract class ClassConstants {
  factory ClassConstants(Dio dio) = _ClassConstants;

  static const list = GET('/list');
  static const token = Header('token');
  static const shadowed = Query('class');
  static const form = FormUrlEncoded();

  @list
  Future<String> all(@token String token, @shadowed int page);

  @form
  @POST('/send')
  Future<void> send(@Field() String a);
}
