import 'package:json_annotation/json_annotation.dart';

part 'keys.g.dart';

const fallbackName = 'nobody';

int _seven() => 7;

Object? _read(Map json, String key) => json[key] ?? json['other'];

class Reader {
  static Object? read(Map<dynamic, dynamic> json, String key) => json[key];
}

@JsonSerializable()
class Keys {
  @JsonKey(name: 'full name')
  final String name;
  @JsonKey(name: r'$id')
  final int id;
  @JsonKey(name: "it's")
  final String? quoted;
  @JsonKey(defaultValue: fallbackName)
  final String title;
  @JsonKey(defaultValue: 1)
  final double ratio;
  @JsonKey(defaultValue: -2.5e-9)
  final double tiny;
  @JsonKey(defaultValue: 1e30)
  final double huge;
  @JsonKey(defaultValue: _seven)
  final int lucky;
  @JsonKey(defaultValue: <String>['a', 'b\n'])
  final List<String> tags;
  @JsonKey(defaultValue: <String, int>{'a': 1, 'b': 2})
  final Map<String, int> map;
  @JsonKey(defaultValue: <int>{1})
  final Set<int> set;
  @JsonKey(defaultValue: true)
  final bool yes;
  @JsonKey(required: true)
  final String needed;
  @JsonKey(required: true, disallowNullValue: true)
  final String? strict;
  @JsonKey(disallowNullValue: true)
  final int? alsoStrict;
  @JsonKey(includeIfNull: false)
  final String? hidden;
  @JsonKey(readValue: _read)
  final String? read;
  @JsonKey(readValue: Reader.read, defaultValue: 3)
  final int number;
  @JsonKey(ignore: true)
  final String? ignored;
  @JsonKey(defaultValue: 5)
  final Duration pause;
  @JsonKey(defaultValue: 'x')
  final Object object;

  Keys(
      this.name,
      this.id,
      this.quoted,
      this.title,
      this.ratio,
      this.tiny,
      this.huge,
      this.lucky,
      this.tags,
      this.map,
      this.set,
      this.yes,
      this.needed,
      this.strict,
      this.alsoStrict,
      this.hidden,
      this.read,
      this.number,
      this.pause,
      this.object,
      {this.ignored});

  factory Keys.fromJson(Map<String, dynamic> json) => _$KeysFromJson(json);
  Map<String, dynamic> toJson() => _$KeysToJson(this);
}

@JsonSerializable()
class CtorDefaults {
  final int a;
  final String b;
  final List<int> c;
  final double d;
  final Duration? e;
  @JsonKey(defaultValue: 2)
  final int f;

  const CtorDefaults(
      {this.a = 1,
      this.b = 'two',
      this.c = const [3],
      this.d = 4,
      this.e,
      this.f = 6});

  factory CtorDefaults.fromJson(Map<String, dynamic> json) =>
      _$CtorDefaultsFromJson(json);
  Map<String, dynamic> toJson() => _$CtorDefaultsToJson(this);
}
