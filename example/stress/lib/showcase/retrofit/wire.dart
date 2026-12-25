// The types that the parsers read and write, and stand-ins for Flutter's
// `compute` and for dart_json_mapper.

import 'dart:async';

Future<R> compute<M, R>(FutureOr<R> Function(M message) run, M message) async =>
    run(message);

class JsonMapper {
  static T? fromMap<T>(Map<String, dynamic>? map) => null;
}

class Wire {
  Wire();
  factory Wire.fromJson(Map<String, dynamic> json) => Wire();
  factory Wire.fromMap(Map<String, dynamic> map) => Wire();
  Map<String, dynamic> toJson() => {};
  Map<String, dynamic> toMap() => {};
}

class Mappable {
  Mappable();
  factory Mappable.fromMap(Map<String, dynamic> map) => Mappable();
  Map<String, dynamic> toMap() => {};
  Map<String, dynamic> toJson() => {};
}

class Empty {}

class Holder<T> {
  Holder();
  factory Holder.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      Holder<T>();
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => {};
}

Wire deserializeWire(Map<String, dynamic> json) => Wire();
List<Wire> deserializeWireList(List<Map<String, dynamic>> json) => [];
Map<String, dynamic> serializeWire(Wire value) => {};
List<Map<String, dynamic>> serializeWireList(List<Wire> values) => [];
Holder<T> deserializeHolder<T>(Map<String, dynamic> json) => Holder<T>();
Holder<Wire> deserializeHolderWire(Map<String, dynamic> json) => Holder<Wire>();
