import 'package:json_annotation/json_annotation.dart';

part 'options.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Snake {
  final int oneTwo;
  final int? ABC;
  Snake(this.oneTwo, this.ABC);
  factory Snake.fromJson(Map<String, dynamic> json) => _$SnakeFromJson(json);
  Map<String, dynamic> toJson() => _$SnakeToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.kebab, createFieldMap: true)
class Kebab {
  final int oneTwo;
  Kebab(this.oneTwo);
}

@JsonSerializable(fieldRename: FieldRename.pascal)
class Pascal {
  final int oneTwo;
  Pascal(this.oneTwo);
}

@JsonSerializable(fieldRename: FieldRename.screamingSnake, createFactory: false)
class Screaming {
  final int oneTwo;
  Screaming(this.oneTwo);
}

@JsonSerializable(createToJson: false)
class NoToJson {
  final int a;
  NoToJson(this.a);
}

@JsonSerializable(includeIfNull: false)
class Sparse {
  final int a;
  final int? b;
  final int c;
  final DateTime? d;
  final dynamic e;
  final int? f;
  final int g;
  Sparse(this.a, this.b, this.c, this.d, this.e, this.f, this.g);
  factory Sparse.fromJson(Map<String, dynamic> json) => _$SparseFromJson(json);
  Map<String, dynamic> toJson() => _$SparseToJson(this);
}

@JsonSerializable(disallowUnrecognizedKeys: true)
class Closed {
  @JsonKey(required: true)
  final int a;
  @JsonKey(name: 'bee')
  final int b;
  Closed(this.a, this.b);
  factory Closed.fromJson(Map<String, dynamic> json) => _$ClosedFromJson(json);
}

@JsonSerializable(constructor: 'named', createToJson: false)
class Named {
  final int a;
  final int b;
  Named(this.a) : b = 0;
  Named.named(this.b) : a = 0;
  factory Named.fromJson(Map<String, dynamic> json) => _$NamedFromJson(json);
}

@JsonSerializable(ignoreUnannotated: true)
class Picky {
  @JsonKey()
  final int? a;
  final int? b;
  @JsonKey(ignore: false)
  int? c;
  int? d;
  Picky({this.a, this.b});
  factory Picky.fromJson(Map<String, dynamic> json) => _$PickyFromJson(json);
  Map<String, dynamic> toJson() => _$PickyToJson(this);
}

@JsonSerializable(checked: true)
class Checked {
  final int a;
  @JsonKey(name: 'b_key', required: true)
  final String? b;
  @JsonKey(defaultValue: 3)
  final int c;
  int? d;
  @JsonKey(readValue: _read)
  int? e;
  @JsonKey(readValue: _read)
  final int? f;
  List<Checked>? g;
  Checked(this.a, this.b, this.c, {this.f});
  factory Checked.fromJson(Map<String, dynamic> json) =>
      _$CheckedFromJson(json);
  Map<String, dynamic> toJson() => _$CheckedToJson(this);
}

Object? _read(Map json, String key) => json[key];

@JsonSerializable(checked: true, anyMap: true)
class CheckedAny {
  final int a;
  CheckedAny(this.a);
  factory CheckedAny.fromJson(Map json) => _$CheckedAnyFromJson(json);
}
