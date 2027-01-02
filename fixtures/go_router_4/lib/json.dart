import 'dart:convert';

import 'package:go_router/go_router.dart';

part 'json.g.dart';

typedef Json = Map<String, dynamic>;

class Plain {
  Plain(this.id);
  factory Plain.fromJson(Json json) => Plain(json['id'] as int);

  final int id;
  Map<String, dynamic> toJson() => {'id': id};
}

abstract interface class HasJson {
  Map<String, dynamic> toJson();
}

mixin WritesJson implements HasJson {
  @override
  Map<String, dynamic> toJson() => {};
}

class Mixed with WritesJson {
  Mixed.fromJson(Map<String, dynamic>? json);
}

abstract class Declared implements HasJson {
  factory Declared.fromJson(Map<String, dynamic> json) => throw UnimplementedError();
}

class Box<T> {
  Box(this.child);
  factory Box.fromJson(Map<String, dynamic> json, T Function(Object? json) read) =>
      Box(read(json['child']));

  final T child;
  Map<String, dynamic> toJson() => {'child': child};
}

@TypedGoRoute<JsonRoute>(path: '/json/:inPath')
class JsonRoute extends GoRouteData with $JsonRoute {
  const JsonRoute({
    required this.inPath,
    required this.plain,
    this.orNull,
    required this.mixed,
    required this.declared,
    required this.box,
    this.deep,
    required this.list,
    this.boxes,
  });

  final Plain inPath;
  final Plain plain;
  final Plain? orNull;
  final Mixed mixed;
  final Declared declared;
  final Box<Plain> box;
  final Box<Box<Plain>>? deep;
  final List<Plain> list;
  final Set<Box<Plain?>>? boxes;
}
