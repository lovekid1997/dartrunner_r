import 'dart:typed_data';

import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'types.g.dart';

@RestApi()
abstract class Types<T> {
  @GET('/')
  Future<Uint8List> bytes();
  @GET('/')
  Future<Uint8List?> maybeBytes();
  @GET('/')
  Future<T> bare();
  @GET('/')
  Future<T?> maybeBare();
  @GET('/')
  Future<Holder<T>> holder();
}
