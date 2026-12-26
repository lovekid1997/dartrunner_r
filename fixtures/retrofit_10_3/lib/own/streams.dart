import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'streams.g.dart';

@RestApi()
abstract class Streams {
  @GET('/')
  @DioResponseType(ResponseType.stream)
  Stream<Uint8List> bytes();
  @GET('/')
  @DioResponseType(ResponseType.stream)
  Stream<String> text();
  @GET('/')
  @DioResponseType(ResponseType.bytes)
  Stream<Uint8List> other();
}

Object keep() => utf8;
