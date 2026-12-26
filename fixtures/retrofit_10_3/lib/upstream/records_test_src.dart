// The classes of generator_test_src.dart that need retrofit_generator 10.3.2:
// records, and generic classes of dart_mappable.

import 'package:retrofit/retrofit.dart';

import 'generator_test_src.dart';

part 'records_test_src.g.dart';

typedef UserRecord = ();

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableRecordReturnType {
  @GET('/xx')
  Future<UserRecord> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableNullableRecordReturnType {
  @GET('/xx')
  Future<UserRecord?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableRecordListReturnType {
  @GET('/xx')
  Future<List<UserRecord>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableRecordBody {
  @POST('/xx')
  Future<void> postResult(@Body() UserRecord body);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableNullableRecordBody {
  @POST('/xx')
  Future<void> postResult(@Body() UserRecord? body);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class GlobalParserDartMappableTest {
  @GET('/xx')
  Future<UserRecord> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableGenericReturnType {
  @POST('/sales')
  Future<BaseResult<dynamic>> createSale(@Body() Map<String, dynamic> body);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableGenericTypedReturnType {
  @GET('/sale')
  Future<BaseResult<User>> getSale();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartMappable)
abstract class DartMappableGenericListReturnType {
  @GET('/sales')
  Future<List<BaseResult<dynamic>>> getSales();
}
