import 'package:json_annotation/json_annotation.dart';

part 'nulls.g.dart';

class Upper extends JsonConverter<String, String> {
  const Upper();
  @override
  String fromJson(String json) => json.toUpperCase();
  @override
  String toJson(String object) => object.toLowerCase();
}

class Lower extends JsonConverter<String, String?> {
  const Lower();
  @override
  String fromJson(String? json) => json ?? '';
  @override
  String? toJson(String object) => object;
}

enum Level { low, high }

@JsonEnum(valueField: 'code')
enum Coded {
  a(null),
  b(2);

  const Coded(this.code);
  final int? code;
}

String? _toText(int value) => null;
int _fromText(String? value) => 1;

/// Values that are only written when they are not null.
@JsonSerializable(includeIfNull: false)
class Sparse {
  Sparse(this.a, this.level, this.when, this.items, this.nested, this.coded);

  final int? a;
  final int always = 1;
  final Level? level;
  final DateTime? when;
  final List<DateTime?>? items;
  final Sparse? nested;
  final Coded coded;
  @Upper()
  String? upper;
  @Lower()
  String? lower;
  @Lower()
  String notNull = '';
  @JsonKey(toJson: _toText, fromJson: _fromText)
  int text = 0;
  @JsonKey(includeIfNull: true)
  String? kept;
  Map<String, Uri?>? links;
  Duration? duration;
  Object? anything;
}

/// A converter at the field and at its getter.
@JsonSerializable()
class Accessor {
  @Upper()
  String get value => _value;
  @Lower()
  set value(String v) => _value = v;
  String _value = '';

  @Lower()
  String plain = '';
}
