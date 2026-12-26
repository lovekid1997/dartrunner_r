import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'adapters.g.dart';

class Either<L, R> {}

class Flow<T> {}

class ToEither<T> extends CallAdapter<Future<T>, Future<Either<T, String>>> {
  @override
  Future<Either<T, String>> adapt(Future<T> Function() call) async => Either();
}

class ToFlow<T> extends CallAdapter<Future<T>, Flow<T>> {
  @override
  Flow<T> adapt(Future<T> Function() call) => Flow();
}

class FromStream<T> extends CallAdapter<Stream<T>, Future<Either<T, String>>> {
  @override
  Future<Either<T, String>> adapt(Stream<T> Function() call) async => Either();
}

class ToWrapped<T> extends CallAdapter<Future<HttpResponse<T>>, Future<Either<T, String>>> {
  @override
  Future<Either<T, String>> adapt(Future<HttpResponse<T>> Function() call) async => Either();
}

@RestApi(callAdapter: ToEither)
abstract class OfClass {
  @GET('/a')
  Future<Either<Entry, String>> one();
  @GET('/a/{id}')
  Future<Either<List<Entry>, String>> list(
    @Path() int id,
    @Query('b') String? b, {
    @Query('c') int c = 1,
    @Header('d') required String d,
  });
  @GET('/b')
  @UseCallAdapter(ToFlow)
  Flow<Entry> flow([@Query('a') int? a, @Query('b') Shade b = Shade.light]);
  @GET('/c')
  @UseCallAdapter(FromStream)
  Future<Either<Entry, String>> stream();
  @GET('/d')
  @UseCallAdapter(ToWrapped)
  Future<Either<Entry, String>> wrapped(@Body() Entry body);
  @GET('/e')
  Future<Either<int, String>> number();
  @GET('/f')
  Future<Either<void, String>> nothing();
  @GET('/g')
  Future<Either<Holder<Entry>, String>> holder();
}

@RestApi()
abstract class WithoutAdapter {
  @GET('/a')
  Future<Entry> one();
  @GET('/a')
  Flow<Entry> flow();
  String get name => '';
  Future<void> concrete() async {}
  @GET('/b')
  @UseCallAdapter(ToEither)
  Future<Either<Entry, String>> either();
}
