import 'package:json_annotation/json_annotation.dart';

import 'inheritance_base.dart';

part 'inheritance.g.dart';

@JsonSerializable()
class Child extends Base with Mixed implements Shape {
  final int own;
  @override
  final String shape;
  int? _hidden;
  @JsonKey(includeIfNull: false)
  @override
  String? get label => super.label;

  Child(this.own, this.shape, {required super.id, super.first = 4});

  factory Child.fromJson(Map<String, dynamic> json) => _$ChildFromJson(json);
  Map<String, dynamic> toJson() => _$ChildToJson(this);
}

@JsonSerializable()
class Accessors {
  int _value = 0;
  int get value => _value;
  set value(int v) => _value = v;

  int get computed => 1;

  set writeOnly(int v) {}

  static int counter = 0;

  int later = 0;
  late String deferred;
  final int fixed = 3;

  @override
  int get hashCode => 0;

  @override
  bool operator ==(Object other) => false;

  Accessors();
  factory Accessors.fromJson(Map<String, dynamic> json) =>
      _$AccessorsFromJson(json);
  Map<String, dynamic> toJson() => _$AccessorsToJson(this);
}

@JsonSerializable(createFactory: false)
class AllGetters {
  int get b => 1;
  final int a = 0;
  int get c => 2;
  @override
  int get hashCode => 0;
}
