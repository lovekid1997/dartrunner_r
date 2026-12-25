import 'dart:io';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'annotation_markers.dart';
import 'annotation_models.dart';

part 'typed.g.dart';

class Full extends TypedExtras {
  const Full({
    this.text,
    this.number,
    this.real,
    this.flag,
    this.shade,
    this.list,
    this.map,
    this.set,
    this.object,
    this.nested,
  });

  static const unused = 'static';

  final String? text;
  final int? number;
  final double? real;
  final bool? flag;
  final Shade? shade;
  final List<Object?>? list;
  final Map<Object, Object?>? map;
  final Set<Object>? set;
  final Marker? object;
  final List<Marker>? nested;

  String get computed => 'computed';
}

class Second extends TypedExtras {
  const Second(this.text, this.other);

  final String text;
  final String other;
}

@RestApi()
abstract class Typed {
  @GET('/t')
  @Full(
    text: 'a',
    number: 1,
    real: 2.0,
    flag: true,
    shade: Shade.dark,
    list: [1, 'b', Shade.light],
    map: {'k': 1, 2: 'v'},
    set: {'x', 'y'},
  )
  Future<void> values();
  @GET('/t')
  @Full(object: Marker.of(1, label: 'l'), nested: [Marker(), Marker.of(2)])
  Future<void> objects();
  @GET('/t')
  @Full(text: 'first', number: 1)
  @Second('second', 'o')
  @Extra({'number': 0, 'last': 'x'})
  Future<void> merged();
  @GET('/t')
  @Full()
  Future<void> empty();
}

/// Nullable files have a check of their own from 9.1.4.
@RestApi()
abstract class Files {
  @POST('/f')
  @MultiPart()
  Future<void> files(
    @Part() File? a,
    @Part() File required, [
    @Part() File? b,
  ]);
  @POST('/f')
  Future<List<int?>> numbers(@Query('a') List<int?> a);
  @POST('/f')
  @MultiPart()
  Future<void> bytes(@Part() List<int?> a, @Part() List<List<int?>> b);
}
