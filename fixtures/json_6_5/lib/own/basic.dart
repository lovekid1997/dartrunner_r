import 'package:json_annotation/json_annotation.dart';

part 'basic.g.dart';

@JsonSerializable()
class Basic {
  String name;
  String? nickname;
  int age;
  int? height;
  double weight;
  double? score;
  num amount;
  num? extra;
  bool flag;
  bool? maybe;
  Object thing;
  Object? anything;
  dynamic whatever;

  Basic(this.name, this.age, this.weight, this.amount, this.flag, this.thing,
      {this.nickname, this.height, this.score, this.extra, this.maybe});

  factory Basic.fromJson(Map<String, dynamic> json) => _$BasicFromJson(json);
  Map<String, dynamic> toJson() => _$BasicToJson(this);
}

@JsonSerializable()
class Scalars {
  final BigInt big;
  final BigInt? maybeBig;
  final DateTime at;
  final DateTime? maybeAt;
  final Duration wait;
  final Duration? maybeWait;
  final Uri link;
  final Uri? maybeLink;

  Scalars(this.big, this.maybeBig, this.at, this.maybeAt, this.wait,
      this.maybeWait, this.link, this.maybeLink);

  factory Scalars.fromJson(Map<String, dynamic> json) =>
      _$ScalarsFromJson(json);
  Map<String, dynamic> toJson() => _$ScalarsToJson(this);
}

@JsonSerializable()
class Empty {
  Empty();
  factory Empty.fromJson(Map<String, dynamic> json) => _$EmptyFromJson(json);
  Map<String, dynamic> toJson() => _$EmptyToJson(this);
}

class Plain {
  int? inherited;
}

@JsonSerializable()
class _Private {
  int? value;
  _Private();
}
