import 'package:retrofit/retrofit.dart';

part 'parsers.g.dart';

class Entry {
  factory Entry.fromJson(Map<String, dynamic> json) => throw json;
  factory Entry.fromMap(Map<String, dynamic> json) => throw json;
  Map<String, dynamic> toJson() => {};
  Map<String, dynamic> toMap() => {};
}

const named = RestApi(parser: Parser.JsonSerializable);

class _Api extends RestApi {
  const _Api() : super(parser: Parser.DartMappable);
}

@RestApi()
abstract class OfOption {
  @GET('/')
  Future<Entry> one();
  @POST('/')
  Future<void> send(@Body() Entry body, @Query('a') Entry? a);
  @GET('/')
  Future<void> empty();
}

@RestApi(parser: Parser.JsonSerializable)
abstract class OfArgument {
  @GET('/')
  Future<Entry> one();
}

@named
abstract class OfConstant {
  @GET('/')
  Future<Entry> one();
}

@_Api()
abstract class OfSubclass {
  @GET('/')
  Future<Entry> one();
}
