import 'package:json_annotation/json_annotation.dart';

import 'primary_base.dart';

part 'primary.g.dart';

@JsonSerializable()
class Simple(final int x, {final String? note, @JsonKey(name: 'zz') var int z = 3});

/// The fields of the body are between and after those of the constructor.
@JsonSerializable(explicitToJson: true)
class Mixed(final int b, {required final List<Point> a, String raw = 'r', final Level level = Level.high}) {
  final String cooked = raw;
  @JsonKey(defaultValue: 7)
  int? late1;
  int get sum => b;
  final Point? point = null;
}

@JsonSerializable()
class Child(super.id, final int k, {super.note, super.flag}) extends Base;

@JsonSerializable()
class Forwarded(final int k, int id) extends Base with Named {
  this : super(id, note: 'x');
}

@JsonSerializable()
class Overrides(super.id, {@JsonKey(name: 'own') @override final String? note}) extends Base;

@JsonSerializable()
class Plain extends Base {
  Plain(super.id, this.k, {super.note});
  final int k;
}

@JsonSerializable()
class const Constant(final int a, [final int b = 1, final List<int> c = const [1, 2]]);

@JsonSerializable(constructor: 'make')
class Other.make(final int a) {
  Other.second(int b) : this.make(b);
}

@JsonSerializable()
class Assigned(this.a, {this.b, required this.c}) {
  final int a;
  int? b;
  @JsonKey(name: 'see')
  final DateTime c;
}

@JsonSerializable(genericArgumentFactories: true)
class Box<T, S extends num>(final T value, final S? size, {final Map<String, T>? all});

@JsonSerializable(fieldRename: FieldRename.snake, checked: true)
class Checked(final int firstValue, {final Uri? someUri, final (int, String) aRecord = (1, 'a')}) {
  this : assert(firstValue > 0);
}

@JsonSerializable(anyMap: true, disallowUnrecognizedKeys: true, createFieldMap: true, createPerFieldToJson: true)
class Options(@JsonKey(required: true, disallowNullValue: true) final int a, {
  @JsonKey(includeFromJson: false, includeToJson: true) final int? hidden,
  @JsonKey(unknownEnumValue: Level.low) final Level? level,
  @JsonKey(fromJson: _read, toJson: _write) final Duration? time,
});

Duration? _read(int? a) => null;
int? _write(Duration? a) => null;

@JsonSerializable(createJsonSchema: true)
class Schema(
  /// How many.
  final int count, {
  final String name = 'a',
  final Level level = Level.low,
});

@JsonEnum(valueField: 'code', alwaysCreate: true)
enum Coded(final int code) { one(1), two(2) }

@JsonEnum(valueField: 'text')
enum Texts(int _, {final String text = 'z'}) { a(1, text: 'A'), b(2) }

@JsonSerializable()
class UsesEnums(final Coded coded, final Texts? texts, final Map<Coded, int> byCode);

@JsonSerializable()
class Inferred(final a, {final b = 1, var c});

@JsonSerializable(createToJson: false)
class Empty();

@JsonSerializable()
class Nested(final Simple simple, final List<Child>? children, final Box<int, double>? box);
