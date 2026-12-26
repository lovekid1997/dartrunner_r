import 'package:json_annotation/json_annotation.dart';

part 'nested.g.dart';

extension type Code(String value) {
  Code.fromJson(String json) : this(json);
  String toJson() => value;
}

extension type Meters(double value) implements double {}

extension type Count(int value) implements int {}

class Holder<T> {
  Holder.fromJson(List<T> json, T Function(Object?) fromJsonT, [int size = 0]);
  Object? toJson(Object? Function(T value) toJsonT) => null;
}

class Twin<A, B> {
  Twin.fromJson(Map<A, B> json, A Function(Object?) fromJsonA, B Function(Object?) fromJsonB);
  Map<String, dynamic> toJson(Object? Function(A a) toJsonA, Object? Function(B b) toJsonB) => {};
}

mixin Printing {}

class Plain {
  Plain.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson() => {};
}

class Mixed = Plain with Printing;

abstract class Jsonable {
  Map<String, dynamic> toJson();
}

class Concrete implements Jsonable {
  Concrete.fromJson(Map<String, dynamic> json);
  @override
  Map<String, dynamic> toJson() => {};
}

@JsonSerializable(explicitToJson: false)
class Nested {
  Nested(this.code, this.holder, this.twin);

  final Code code;
  final Holder<int> holder;
  final Twin<String, int> twin;
  Code? maybeCode;
  Meters meters = Meters(0);
  Meters? maybeMeters;
  Count count = Count(0);
}

@JsonSerializable(explicitToJson: true)
class Deep {
  Deep(this.concrete);

  final Concrete concrete;
  Mixed? mixed;
}
