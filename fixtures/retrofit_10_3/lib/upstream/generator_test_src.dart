// Copied from the tests of retrofit_generator 10.3.4:
// test/src/generator_test_src.dart (MIT, see THIRD_PARTY_NOTICES.md). Without
// the test annotations and the cases that the original refuses.

import 'dart:io';

import 'dart:typed_data';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'result.pb.dart';

part 'generator_test_src.g.dart';

class Resource<T> {}

class MockCallAdapter1<T> extends CallAdapter<Future<T>, Future<Resource<T>>> {
  @override
  Future<Resource<T>> adapt(Future<T> Function() call) async {
    return Resource();
  }
}

@RestApi()
abstract class TestCallAdapter1 {
  @UseCallAdapter(MockCallAdapter1)
  @GET('path')
  Future<Resource<GenericUser<User>>> getUser();
}

class Either<L, R> {}

class MockCallAdapter2<T>
    extends CallAdapter<Future<T>, Future<Either<T, String>>> {
  @override
  Future<Either<T, String>> adapt(Future<T> Function() call) async {
    return Either();
  }
}

@RestApi()
abstract class TestCallAdapter2 {
  @UseCallAdapter(MockCallAdapter2)
  @GET('path')
  Future<Either<User, String>> getUser();
}

class Flow<T> {}

class MockCallAdapter3<T> extends CallAdapter<Future<T>, Flow<T>> {
  @override
  Flow<T> adapt(Future<T> Function() call) {
    return Flow();
  }
}

@RestApi()
abstract class TestCallAdapter3 {
  @UseCallAdapter(MockCallAdapter3)
  @GET('path')
  Flow<User> getUser();
}

class Config {
  const Config({
    required this.date,
    required this.type,
    required this.shouldReplace,
    required this.subConfig,
  });

  final String date;
  final String type;
  final bool shouldReplace;
  final Map<String, dynamic> subConfig;
}

enum FileType { mp4, mp3 }

class DummyTypedExtras extends TypedExtras {
  const DummyTypedExtras({
    required this.id,
    required this.config,
    required this.fileTypes,
    required this.sources,
    required this.shouldProceed,
    this.canFly,
  });

  final String id;
  final Config config;
  final List<FileType> fileTypes;
  final Set<String> sources;
  final bool shouldProceed;
  final bool? canFly;
}

@RestApi()
abstract class TypedExtrasTest {
  @DummyTypedExtras(
    id: '1234',
    config: Config(
      date: '24-10-2024',
      type: 'analytics',
      shouldReplace: true,
      subConfig: {'date': '24-11-2025'},
    ),
    fileTypes: [FileType.mp3, FileType.mp4],
    sources: {'internet', 'local'},
    shouldProceed: true,
  )
  @GET('path')
  Future<void> list();
}

class AnotherDummyTypedExtras extends TypedExtras {
  const AnotherDummyTypedExtras({
    required this.peanutButter,
    required this.mac,
    required this.id,
  });

  final String peanutButter;
  final String mac;
  final String id;
}

@RestApi()
abstract class MultipleTypedExtrasTest {
  @DummyTypedExtras(
    id: '1234',
    config: Config(
      date: '24-10-2024',
      type: 'analytics',
      shouldReplace: true,
      subConfig: {'date': '24-11-2025'},
    ),
    fileTypes: [FileType.mp3, FileType.mp4],
    sources: {'internet', 'local'},
    shouldProceed: true,
  )
  @AnotherDummyTypedExtras(peanutButter: 'Jelly', mac: 'Cheese', id: '12345')
  @Extra({'bacon': 'sausage'})
  @GET('path')
  Future<void> list();
}

@RestApi()
abstract class RestClient {}

@RestApi(baseUrl: 'http://httpbin.org/')
abstract class BaseUrl {}

@RestApi()
abstract class EmptyExtras {
  @GET('/list/')
  @Extra({})
  Future<void> list();
}

@RestApi()
abstract class ExtrasWithPrimitiveValues {
  @GET('/list/')
  @Extra({'key': 'value'})
  Future<void> list();
}

@RestApi()
abstract class MultipleExtrasWithPrimitiveValues {
  @GET('/list/')
  @Extra({'key': 'value'})
  @Extra({'key2': 'value2'})
  Future<void> list();
}

@RestApi()
abstract class ExtrasWithCustomConstant {
  @GET('/list/')
  @Extra({'key': CustomConstant()})
  Future<void> list();
}

@RestApi()
abstract class TestExtrasWithNullable {
  @GET('/list/')
  Future<void> list(@Extras() Map<String, dynamic>? extras);
}

@RestApi()
abstract class TestExtrasWithMap {
  @GET('/list/')
  @Extra({'key': 'value'})
  Future<void> list(@Extras() Map<String, dynamic> extras);
}

@RestApi()
abstract class TestExtrasWithObject {
  @GET('/list/')
  Future<void> list(@Extras() User u);
}

class CustomConstant {
  const CustomConstant();
}

@RestApi()
abstract class EmptyHeaders {
  @GET('/list/')
  @Headers(<String, dynamic>{})
  Future<void> list();
}

@RestApi()
abstract class HeadersWithPrimitiveValues {
  @GET('/list/')
  @Headers(<String, dynamic>{'key': 'value'})
  Future<void> list();
}

@RestApi()
abstract class MultipleHeadersWithPrimitiveValues {
  @GET('/list/')
  @Headers(<String, dynamic>{'key': 'value'})
  @Headers(<String, dynamic>{'key2': 'value2'})
  Future<void> list();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class HttpGetTest {
  @GET('/get')
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class HttpPostTest {
  @POST('/post')
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class HttpPutTest {
  @PUT('/put')
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class HttpDeleteTest {
  @DELETE('/delete')
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class HttpPatchTest {
  @PATCH('/delete')
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class FormUrlEncodedTest {
  @POST('/get')
  @FormUrlEncoded()
  Future<String> ip();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class MultipartTest {
  @POST('/get')
  @MultiPart()
  Future<String> ip();
}


@RestApi()
abstract class PathTest {
  @GET('/image/{imageType}/{id}_XL.png')
  Future<HttpResponse<dynamic>> getImage(
    @Path('imageType') ImageType imageType,
    @Path('id') String id,
  );
}

@RestApi()
abstract class MultiplePathTest {
  @GET('/image/{imageType}/{id}/{id}_XL.png')
  Future<HttpResponse<dynamic>> getImage(
    @Path('imageType') ImageType imageType,
    @Path('id') String id,
  );
}

enum ImageType { icon, large }

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class FilePartTest {
  @POST('/profile')
  Future<String> setProfile(@Part() File image);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class FilePartWithCustomNameTest {
  @POST('/profile')
  Future<String> setProfile(
    @Part(name: 'image', fileName: 'my_profile_image.jpg') File image,
  );
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class FilePartWithMultipartListTest {
  @POST('/profile')
  Future<String> setProfile(@Part() List<MultipartFile> images);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class FilePartWithNullableMultipartListTest {
  @POST('/profile')
  Future<String> setProfile(@Part() List<MultipartFile>? images);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class SingleMultipartFilePartTest {
  @POST('/profile')
  Future<String> setProfile(@Part() MultipartFile image);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class SingleNullableMultipartFilePartTest {
  @POST('/profile')
  Future<String> setProfile(@Part() MultipartFile? image);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class MultipartFilePartWithCustomNameTest {
  @POST('/profile')
  Future<String> setProfile(@Part(name: 'some_file') MultipartFile someFile);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableMultipartFilePartWithCustomNameTest {
  @POST('/profile')
  Future<String> setProfile(@Part(name: 'some_file') MultipartFile? someFile);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class UploadFileInfoPartTest {
  @POST('/profile')
  Future<String> setProfile(@Part() File image);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class GenericCast {
  @POST('/users/1')
  Future<User> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableGenericCast {
  @POST('/users/1')
  Future<User?> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class StreamReturnType {
  @POST('/users/1')
  Stream<User> getUser();
}

enum TestEnum { A, B }

@RestApi()
abstract class EnumReturnType {
  @GET('/')
  Future<TestEnum> getTestEnum();
}

enum EnumParam { enabled, disabled }

@RestApi()
abstract class TestQueryParamEnum {
  @GET('/test')
  Future<void> getTest(@Query('test') EnumParam? status);
}

enum FromJsonEnum {
  a('a'),
  b('b');

  const FromJsonEnum(this.json);

  factory FromJsonEnum.fromJson(String json) =>
      values.firstWhere((e) => e.json == json);

  final String json;
}

@RestApi()
abstract class EnumFromJsonReturnType {
  @GET('/')
  Future<FromJsonEnum> getTestEnum();
}

@RestApi()
abstract class NullableEnumReturnType {
  @GET('/')
  Future<TestEnum?> getTestEnum();
}

@RestApi()
abstract class NullableEnumFromJsonReturnType {
  @GET('/')
  Future<FromJsonEnum?> getTestEnum();
}

enum IntFromJsonEnum {
  one(1),
  two(2);

  const IntFromJsonEnum(this.value);

  factory IntFromJsonEnum.fromJson(int value) =>
      values.firstWhere((e) => e.value == value);

  final int value;
}

@RestApi()
abstract class IntEnumFromJsonReturnType {
  @GET('/')
  Future<IntFromJsonEnum> getTestEnum();
}

@RestApi()
abstract class NullableIntEnumFromJsonReturnType {
  @GET('/')
  Future<IntFromJsonEnum?> getTestEnum();
}

enum ToJsonEnum {
  plus(1),
  minus(-1);

  const ToJsonEnum(this.value);

  final int value;

  int toJson() => value;
}

@RestApi()
abstract class TestQueryParamEnumToJson {
  @GET('/test')
  Future<void> getTest(@Query('test') ToJsonEnum? status);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class StreamReturnModifier {
  @POST('/users/1')
  Stream<User> getUser();
}

class UserExtraInfo {
  const UserExtraInfo();

  // ignore: avoid_unused_constructor_parameters
  factory UserExtraInfo.fromJson(Map<String, Object?> json) =>
      const UserExtraInfo();

  Map<String, dynamic> toJson() => <String, dynamic>{};
}

class User implements AbstractUser {
  const User();

  // ignore: avoid_unused_constructor_parameters
  factory User.fromJson(Map<String, dynamic> json) => const User();

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{};
}

@JsonSerializable(genericArgumentFactories: true)
class GenericUser<T> implements AbstractUser {
  GenericUser();

  factory GenericUser.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => GenericUser<T>();

  factory GenericUser.fromMap(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => GenericUser<T>();

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{};
}

@JsonSerializable(genericArgumentFactories: false)
class GenericUserWithoutGenericArgumentFactories<T> implements AbstractUser {
  GenericUserWithoutGenericArgumentFactories();

  factory GenericUserWithoutGenericArgumentFactories.fromJson() =>
      GenericUserWithoutGenericArgumentFactories<T>();

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{};
}

class JsonSerializable {
  const JsonSerializable({required this.genericArgumentFactories});

  final bool genericArgumentFactories;
}

mixin AbstractUserMixin {
  Map<String, dynamic> toJson();
}

abstract interface class AbstractUser with AbstractUserMixin {
  factory AbstractUser.fromJson(Map<String, dynamic> json) =>
      User.fromJson(json);
}

Map<String, dynamic> serializeUser(User object) => object.toJson();

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class GenericCastBasicType {
  @POST('/users/1')
  Future<String> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableGenericCastBasicType {
  @POST('/users/1')
  Future<String?> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBody {
  @POST('/users')
  Future<String> createUser(@Body() User user);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestDynamicRequiredBody {
  @POST('/users')
  // ignore: avoid_annotating_with_dynamic
  Future<String> createUser({@Body() required dynamic user});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestDynamicBody {
  @POST('/users')
  // ignore: avoid_annotating_with_dynamic
  Future<String> createUser({@Body() dynamic user});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyRequired {
  @POST('/api/upload/ossSignNew')
  Future<void> ossSignNewUsingPost({@Body() required Object model});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectSingleBodyExtra {
  @POST('/users')
  Future<String> createUser(@BodyExtra('user_id') String userId);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectSingleBodyExtra1 {
  @POST('/users')
  Future<String> createUser({@BodyExtra('user_id') required String userId});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyExtra {
  @POST('/users')
  Future<String> createUser(
    @Body() User user, {
    @BodyExtra('update_timestamp') required int timestamp,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyExtraWithoutBody {
  @POST('/users')
  Future<String> createUser({
    @BodyExtra('user_name') required String userName,
    @BodyExtra('update_timestamp') required int timestamp,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyExtraOptional {
  @POST('/users')
  Future<String> createUser({
    @BodyExtra('user', expand: true) User? user,
    @BodyExtra('update_timestamp') int? timestamp,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyExtraMultiExpandObject {
  @POST('/users')
  Future<String> createUser({
    @BodyExtra('user', expand: true) required User user,
    @BodyExtra('extra_info', expand: true) required UserExtraInfo extraInfo,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectBodyNullable {
  @POST('/users')
  Future<String> createUser({@Body() User? user});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestAbstractObjectBody {
  @POST('/users')
  Future<String> createUser(@Body() AbstractUser user);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestAbstractObjectBodyNullable {
  @POST('/users')
  Future<String> createUser({@Body() AbstractUser? user});
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestObjectQueries {
  @POST('/users')
  Future<String> createUser(
    @Query('u') User u,
    @Queries() User user1,
    @Queries() User user2,
  );

  @POST('/users')
  Future<String> createNullableUser(
    @Query('u') User u, {
    @Queries() User? user3,
    @Queries() User? user4,
  });
}

class CustomObject {
  CustomObject(this.id);

  final String id;
}

@RestApi()
abstract class TestQueryParamDateTime {
  @GET('/test')
  Future<void> getTest(@Query('test') DateTime? date);
}

// Extension type that wraps String (basic type)
extension type StringParam(String str) implements String {}

@RestApi()
abstract class TestQueryParamExtensionTypeBasic {
  @GET('/test')
  Future<void> getTest(@Query('query') StringParam query);
}

@RestApi()
abstract class TestQueryParamExtensionTypeBasicNullable {
  @GET('/test')
  Future<void> getTest(@Query('query') StringParam? query);
}

// Extension type with toJson method
extension type UserIdParam(String id) implements String {
  String toJson() => id;
}

@RestApi()
abstract class TestQueryParamExtensionTypeWithToJson {
  @GET('/test')
  Future<void> getTest(@Query('userId') UserIdParam userId);
}

@RestApi()
abstract class TestQueryParamExtensionTypeWithToJsonNullable {
  @GET('/test')
  Future<void> getTest(@Query('userId') UserIdParam? userId);
}

@RestApi()
abstract class TestResponseTypeStream {
  @GET('/download')
  @DioResponseType(ResponseType.stream)
  Stream<Uint8List> downloadFile();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapBodyWithGenericList {
  @GET('/xx')
  Future<Map<String, List<GenericUser<User>>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapBodyWithGeneric {
  @GET('/xx')
  Future<Map<String, GenericUser<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapBodyWithGenericTypeParameter<T> {
  @GET('/xx')
  Future<Map<String, GenericUser<T>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestBasicListString {
  @GET('/xx')
  Future<List<String>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestBasicListString {
  @GET('/xx')
  Future<List<String>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestBasicListBool {
  @GET('/xx')
  Future<List<bool>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestBasicListBool {
  @GET('/xx')
  Future<List<bool>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestBasicListInt {
  @GET('/xx')
  Future<List<int>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestBasicListInt {
  @GET('/xx')
  Future<List<int>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestBasicListDouble {
  @GET('/xx')
  Future<List<double>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestBasicListDouble {
  @GET('/xx')
  Future<List<double>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestCancelToken {
  @POST('/users')
  Future<String> createUser(
    @Body() User user,
    @CancelRequest() CancelToken cancelToken,
  );
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestSendProgress {
  @POST('/users')
  Future<String> createUser(
    @Body() User user,
    @SendProgress() ProgressCallback onSendProgress,
  );
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestReceiveProgress {
  @POST('/users')
  Future<String> createUser(
    @Body() User user,
    @ReceiveProgress() ProgressCallback onReceiveProgress,
  );
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestHeadMethod {
  @HEAD('/')
  Future<String> testHeadMethod();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestOptionsMethod {
  @OPTIONS('/')
  Future<String> testOptionsMethod();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestQueryMethod {
  @QUERY('/')
  Future<String> testQueryMethod();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestQueryMethodWithBody {
  @QUERY('/search')
  Future<String> testQueryMethodWithBody(@Body() Map<String, dynamic> query);
}

@RestApi()
abstract class TestHttpResponseVoid {
  @GET('/')
  Future<HttpResponse<void>> noResponseData();
}

@RestApi()
abstract class TestHttpResponseObject {
  @GET('/')
  Future<HttpResponse<Map<String, dynamic>>> responseWithObject();
}

@RestApi()
abstract class TestHttpResponseArray {
  @GET('/')
  Future<HttpResponse<List<String>>> responseWithArray();
}

@RestApi()
abstract class TestFileList {
  @POST('/')
  Future<void> testFileList(@Part() List<File> files);

  @POST('/')
  Future<void> testOptionalFileList(@Part() List<File>? files);

  @POST('/')
  Future<void> testOptionalFile({@Part() File file});

  @POST('/')
  Future<void> testNullableOptionalFile({@Part() File? file});
}

// @JsonEnum()
enum TestEnumWithToJson {
  // @JsonValue('A')
  A('A'),
  // @JsonValue('B')
  B('B');

  const TestEnumWithToJson(this.json);

  final String? json;

  String? toJson() => json;
}

@RestApi()
abstract class TestModelList {
  @POST('/')
  Future<void> testUserList(@Part() List<User> users);

  @POST('/')
  Future<void> testUser(@Part(name: 'item') User user);

  @POST('/')
  Future<void> testListMap(@Part() List<Map<String, dynamic>> mapList);

  @POST('/')
  Future<void> testMap(@Part() Map<String, dynamic> map);

  @POST('/')
  Future<void> testEnum(@Part() TestEnum enumValue);

  @POST('/')
  Future<void> testEnumWithToJsonType(@Part() TestEnumWithToJson enumValue);

  @POST('/')
  Future<void> testEnumList(@Part() List<TestEnum> enumValues);

  @POST('/')
  Future<void> testEnumWithToJsonList(
    @Part() List<TestEnumWithToJson> enumValues,
  );

  @POST('/')
  Future<void> testBasicType(
    @Part() int a,
    @Part() double b, {
    @Part() String? c,
    @Part() bool d,
  });
}

@RestApi()
abstract class CustomOptions {
  @GET('')
  Future<void> testOptions(@DioOptions() Options options);
}

// Test that a service without @DioOptions does not get newRequestOptions method
// We check by verifying that the expected code pattern is generated without newRequestOptions
@RestApi()
abstract class ServiceWithoutCustomOptions {
  @GET('/data')
  Future<String> getData();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartJsonMapper)
abstract class JsonMapperGenericCast {
  @POST('/xx')
  Future<User> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartJsonMapper)
abstract class NullableJsonMapperGenericCast {
  @POST('/xx')
  Future<User?> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartJsonMapper)
abstract class JsonMapperTestListBody {
  @GET('/xx')
  Future<List<User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartJsonMapper)
abstract class JsonMapperTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.DartJsonMapper)
abstract class JsonMapperTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableGenericCast {
  @POST('/xx')
  Future<User> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class NullableMapSerializableGenericCast {
  @POST('/xx')
  Future<User?> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableTestListBody {
  @GET('/xx')
  Future<List<User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class NullableMapSerializableTestListBody {
  @GET('/xx')
  Future<List<User>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class NullableMapSerializableTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class NullableMapSerializableTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableTestMapBodyWithGenericList {
  @GET('/xx')
  Future<Map<String, List<GenericUser<User>>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.MapSerializable)
abstract class MapSerializableTestMapBodyWithGeneric {
  @GET('/xx')
  Future<Map<String, GenericUser<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeGenericCast {
  @POST('/xx')
  Future<User> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class NullableComputeGenericCast {
  @POST('/xx')
  Future<User?> getUser();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeTestListBody {
  @GET('/xx')
  Future<List<User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class NullableComputeTestListBody {
  @GET('/xx')
  Future<List<User>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class NullableComputeTestMapBody {
  @GET('/xx')
  Future<Map<String, List<User>>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class NullableComputeTestMapBody2 {
  @GET('/xx')
  Future<Map<String, User>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeQuery {
  @GET('/xx')
  Future<void> getResult(@Query('u') User user);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class ComputeQueries {
  @GET('/xx')
  Future<void> getResult(@Queries() User user);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class TestComputeObjectBody {
  @GET('/xx')
  Future<void> getResult(@Body() User user);
}

class SmsCodeRequest {
  const SmsCodeRequest();

  Map<String, dynamic> toJson() => <String, dynamic>{};
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class TestComputeObjectBodyWithoutSerializeFn {
  @POST('/user/sendCode')
  Future<void> sendSmsCode(@Body() SmsCodeRequest smsCodeRequest);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class TestComputeObjectListBody {
  @GET('/xx')
  Future<void> getResult(@Body() List<User> users);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class TestComputeNullableObjectBody {
  @GET('/xx')
  Future<void> getResult(@Body() User? user);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.JsonSerializable)
abstract class TestComputeNullableObjectListBodyJsonSerializable {
  @GET('/xx')
  Future<void> getResult(@Body() List<User>? user);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.FlutterCompute)
abstract class TestComputeNullableObjectListBodyFlutterCompute {
  @GET('/xx')
  Future<void> getResult(@Body() List<User>? user);
}

@RestApi()
abstract class MapBodyShouldBeCleanTest {
  @PUT('/')
  Future<void> update(@Body(nullToAbsent: true) Map<String, dynamic> data);
}

@RestApi()
abstract class JsonSerializableBodyShouldBeCleanTest {
  @PUT('/')
  Future<void> update(@Body(nullToAbsent: true) User obj);
}

@RestApi()
abstract class NullableTypedMapBodyTest {
  @POST('/test')
  Future<dynamic> map({@Body() Map<String, String>? body});
}

@RestApi()
abstract class NonJsonSerializableBodyShouldNotBeCleanTest {
  @PUT('/')
  Future<void> update(@Body() String str);
}

@RestApi()
abstract class ListBodyShouldNotBeCleanTest {
  @PUT('/')
  Future<void> update(@Body() List<User> users);
}

@RestApi()
abstract class DynamicInnerGenericTypeShouldBeCastedAsDynamic {
  @PUT('/')
  Future<GenericUser<dynamic>> get();
}

@RestApi()
abstract class DynamicInnerListGenericTypeShouldBeCastedRecursively {
  @PUT('/')
  Future<GenericUser<List<User>>> get();
}

@RestApi()
abstract class NullableDynamicInnerListGenericTypeShouldBeCastedRecursively {
  @PUT('/')
  Future<GenericUser<List<User>>?> get();
}

@RestApi()
abstract class DynamicInnerGenericTypeShouldBeCastedAsMap {
  @PUT('/')
  Future<GenericUser<User>> get();
}

@RestApi()
abstract class NestGenericTypeShouldBeCastedRecursively {
  @PUT('/')
  Future<GenericUser<GenericUser<User>>> get();
}

@RestApi()
abstract class NullableDynamicInnerGenericTypeShouldBeCastedAsMap {
  @PUT('/')
  Future<GenericUser<User>?> get();
}

@RestApi()
abstract class DynamicNullableInnerGenericTypeShouldBeCastedAsMap {
  @PUT('/')
  Future<GenericUser<User?>> get();
}

@RestApi()
abstract class NullableDynamicNullableInnerGenericTypeShouldBeCastedAsMap {
  @PUT('/')
  Future<GenericUser<User?>?> get();
}

@RestApi()
abstract class DynamicInnerListGenericPrimitiveTypeShouldBeCastedRecursively {
  @PUT('/')
  Future<GenericUser<List<double>>> get();
}

@RestApi()
abstract class NullableDynamicInnerListGenericPrimitiveTypeShouldBeCastedRecursively {
  @PUT('/')
  Future<GenericUser<List<double>>?> get();
}

@RestApi()
abstract class DynamicInnerListGenericDynamicTypeShouldBeCastedAsIs {
  @PUT('/')
  Future<GenericUser<List<dynamic>>> get();
}

@RestApi()
abstract class NullableDynamicInnerListGenericDynamicTypeShouldBeCastedAsIs {
  @PUT('/')
  Future<GenericUser<List<dynamic>>?> get();
}

@RestApi()
abstract class DynamicInnerGenericTypeShouldBeWithoutGenericArgumentType {
  @PUT('/')
  Future<GenericUserWithoutGenericArgumentFactories<dynamic>> get();
}

@RestApi()
abstract class NullableDynamicInnerGenericTypeShouldBeWithoutGenericArgumentType {
  @PUT('/')
  Future<GenericUserWithoutGenericArgumentFactories<dynamic>?> get();
}

@RestApi()
abstract class NoBodyGeneratesNullBody {
  @PUT('/')
  @NoBody()
  Future<GenericUser<dynamic>> puy();
}

mixin MethodInMixin {
  @GET('https://httpbin.org/')
  Future<void> someGet();
}

@RestApi()
abstract class NoMethods with MethodInMixin {}

@RestApi()
abstract class NullableGenericCastFetch {
  @GET('/')
  Future<User?> get();
}

@RestApi()
abstract class GenericCastFetch {
  @GET('/')
  Future<User> get();
}

@RestApi()
abstract class CombineBaseUrls {
  @GET('/')
  Future<User> get();
}

@RestApi()
abstract class ProtoSupportParserJsonSerializable {
  @GET('/')
  Future<Result> get(@Body() Params params);
}

@RestApi(parser: Parser.DartJsonMapper)
abstract class ProtoSupportParserDartJsonMapper {
  @GET('/')
  Future<Result> get(@Body() Params params);
}

@RestApi(parser: Parser.MapSerializable)
abstract class ProtoSupportParserMapSerializable {
  @GET('/')
  Future<Result> get(@Body() Params params);
}

@RestApi(parser: Parser.FlutterCompute)
abstract class ProtoSupportParserFlutterCompute {
  @GET('/')
  Future<Result> get(@Body() Params params);
}

@RestApi()
abstract class MultipartWithMultiplePathParams {
  @MultiPart()
  @POST('post/{id}/comments/{commentId}')
  Future<String> multipartBodyWithMultiplePathParameter(
    @Path('id') String id,
    @Path('commentId') String commentId,
    @Part() Map<String, dynamic> body,
  );
}

@RestApi()
abstract class MultipartWithSinglePathParams {
  @MultiPart()
  @POST('post/{id}/comments')
  Future<String> multipartBodyWithSinglePathParameter(
    @Path('id') String id,
    @Part() Map<String, dynamic> body,
  );
}

@RestApi()
abstract class MultipartWithMultiplePathParamsPUT {
  @MultiPart()
  @PUT('post/{id}/comments/{commentId}')
  Future<String> multipartBodyWithMultiplePathParameter(
    @Path('id') String id,
    @Path('commentId') String commentId,
    @Part() Map<String, dynamic> body,
  );
}

@RestApi()
abstract class UseResult {
  @GET('https://httpbin.org/')
  Future<String> someGet();
}

@RestApi()
abstract class UseResultForVoid {
  @GET('https://httpbin.org/')
  Future<void> someGet();
}

@RestApi(headers: {'User-Agent': 'MyApp/1.0.0', 'X-Platform': 'mobile'})
abstract class GlobalHeaders {
  @GET('/list/')
  Future<void> list();
}

@RestApi(headers: {'User-Agent': 'MyApp/1.0.0', 'X-Platform': 'mobile'})
abstract class GlobalHeadersWithMethodHeaders {
  @GET('/list/')
  @Headers(<String, dynamic>{'Authorization': 'Bearer token'})
  Future<void> list();
}

@RestApi(headers: {'User-Agent': 'MyApp/1.0.0', 'X-Platform': 'mobile'})
abstract class GlobalHeadersOverriddenByMethodHeaders {
  @GET('/list/')
  @Headers(<String, dynamic>{'X-Platform': 'override-value'})
  Future<void> list();
}

@RestApi(headers: {'X-Custom': 'value'})
abstract class GlobalHeadersWithDynamicHeaders {
  @GET('/list/')
  Future<void> list(@Header('X-Dynamic') String dynamicHeader);
}

@RestApi(headers: {'X-Count': 42, 'X-Enabled': true, 'X-Rate': 3.14})
abstract class GlobalHeadersWithDifferentTypes {
  @GET('/list/')
  Future<void> list();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartMapWithFileTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFile({
    @Part(name: 'file') required File file,
    @PartMap() Map<String, dynamic>? partMetadata,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartMapWithFileAndStaticDefaultsTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFile({
    @Part(name: 'file', fileName: 'default.txt', contentType: 'text/plain')
    required File file,
    @PartMap() Map<String, dynamic>? partMeta,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartMapWithNullableFileTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFile({
    @Part(name: 'file') File? file,
    @PartMap() Map<String, dynamic>? partMetadata,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartMapWithNullableFileAndStaticDefaultsTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFile({
    @Part(name: 'file', fileName: 'default.txt', contentType: 'text/plain')
    File? file,
    @PartMap() Map<String, dynamic>? partMeta,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartMapWithListIntTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadData({
    @Part(name: 'data') required List<int> data,
    @PartMap() Map<String, dynamic>? meta,
  });
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartWithMapStringFileTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFiles(@Part() Map<String, File> files);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartWithNullableMapStringFileTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFiles(@Part() Map<String, File>? files);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class PartWithMapStringMultipartFileTest {
  @POST('/upload')
  @MultiPart()
  Future<String> uploadFiles(@Part() Map<String, MultipartFile> files);
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapWithNullableBasicType {
  @GET('/test')
  Future<Map<String, String?>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class NullableTestMapWithNullableBasicType {
  @GET('/test')
  Future<Map<String, String?>?> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapWithNullableInt {
  @GET('/test')
  Future<Map<String, int?>> getResult();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestMapWithNullableBool {
  @GET('/test')
  Future<Map<String, bool?>> getResult();
}

@RestApi()
abstract class TestBareTypeParameter {
  @GET('/test')
  Future<T> get<T>();
}

@RestApi()
abstract class TestBareTypeParameterNullable {
  @GET('/test')
  Future<T?> getNullable<T>();
}

// Tests for ResponseType.stream with Stream<Uint8List> and Stream<String>

@RestApi()
abstract class TestResponseTypeStreamString {
  @GET('/events')
  @DioResponseType(ResponseType.stream)
  Stream<String> getServerEvents();
}



// Freezed + json_serializable declare fromJson in source. toJson lives in the
// generated mixin / private impl, which retrofit_generator may not see yet.
class FreezedJsonModel {
  const FreezedJsonModel();

  // ignore: avoid_unused_constructor_parameters
  factory FreezedJsonModel.fromJson(Map<String, dynamic> json) =>
      const FreezedJsonModel();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestFreezedJsonModelBody {
  @POST('/models')
  Future<void> create(@Body() FreezedJsonModel model);
}

abstract class AbstractToJsonModel {
  const AbstractToJsonModel();

  Map<String, dynamic> toJson();
}

@RestApi(baseUrl: 'https://httpbin.org/')
abstract class TestAbstractToJsonModelBody {
  @POST('/models')
  Future<void> create(@Body() AbstractToJsonModel model);
}

@RestApi(baseUrl: 'https://httpbin.org/', parser: Parser.JsonSerializable)
abstract class GlobalParserOverrideTest {
  @GET('/xx')
  Future<User> getUser();
}

class BaseResult<T> {
  final T? data;
  BaseResult(this.data);
}

