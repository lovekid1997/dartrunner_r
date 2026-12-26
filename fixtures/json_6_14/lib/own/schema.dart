import 'package:json_annotation/json_annotation.dart';

part 'schema.g.dart';

enum Color { red, green }

/// The description of the class is not used.
@JsonSerializable(createJsonSchema: true)
class Schema {
  Schema({
    required this.id,
    this.count = 3,
    this.ratio = 1,
    this.name = 'it\'s \$5',
    this.flag = true,
    this.tags = const [],
    this.color = Color.red,
    this.next,
    required this.leaf,
    this.leaves,
    this.byName,
  });

  /// The id.
  ///
  /// With `code`, and more
  /// lines.
  final int id;

  /** Block comment. */
  final int count;

  /**
   * More * stars
   * and lines.
   */
  final double ratio;

  // Not a doc comment.
  final String name;
  final bool? flag;
  final List<String> tags;
  final Color color;
  final Schema? next;
  final Leaf leaf;
  final List<Leaf>? leaves;
  final Map<String, List<Leaf?>>? byName;

  int get computed => 1;

  @JsonKey(includeToJson: true)
  String get shown => '';

  @JsonKey(name: 'renamed', defaultValue: 4)
  int later = 1;

  @JsonKey(defaultValue: 4)
  double wrongDefault = 1;

  @JsonKey(required: true)
  String? needed;

  @JsonKey(includeToJson: false)
  String? hidden;

  @JsonKey(ignore: true)
  String? ignored;

  BigInt? big;
  num? number;
  DateTime? when;
  Uri? link;
  Duration? duration;
  Object? object;
  dynamic anything;
  Set<int> numbers = {};
  (int, String)? record;
  Plain? plain;
  Plain? again;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class Leaf {
  Leaf(this.leafName, {this.withDefault = 2, this.self, this.up});

  /// A name.
  final String leafName;
  final int withDefault;
  final Leaf? self;
  final Schema? up;
  static int count = 0;
  int? _private;
  int? get private => _private;
}

/// Without an annotation.
class Plain {
  Plain({required this.a, this.b = 'b', this.other});
  factory Plain.fromJson(Map<String, dynamic> json) => Plain(a: 1);
  Map<String, dynamic> toJson() => {};
  final int a;
  final String b;
  final Other? other;
  int c = 1;
  int? d;
}

class Other {
  const Other();
}

@JsonSerializable(createJsonSchema: true, genericArgumentFactories: true)
class _Private<T> {
  _Private(this.value, this.values);
  final T value;
  final List<T>? values;
}

/// Keeps the private class in use.
List<Object> keep() => [_Private<int>(1, null), _$PrivateFromJson, _$PrivateToJson, _$_PrivateJsonSchema];
