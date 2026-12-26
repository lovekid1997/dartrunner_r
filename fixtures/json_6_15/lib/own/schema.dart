import 'package:json_annotation/json_annotation.dart';

part 'schema.g.dart';

enum Color { red, green }

enum Level {
  @JsonValue(1)
  low,
  @JsonValue(null)
  unset,
}

class Base {
  int _inherited = 0;
  set inherited(int value) => _inherited = value;
}

class Child {
  Child(this.color);
  final Color? color;
  Child? next;
}

@JsonSerializable(createJsonSchema: true, createFactory: false, createToJson: false)
class Schema extends Base {
  Schema({
    this.color = Color.green,
    this.level = Level.unset,
    this.ratio = 1,
    this.amount = 2,
    this.fraction = 0.5,
    this.tags = const ['a'],
    this.colors = const {Color.red},
    this.counts = const {'a': 1},
    this.byColor = const {Color.red: 2},
    this.anything = 3,
    this.object = 'o',
    this.nothing,
    this.records = const (1,),
    this.callback = print,
    this.nested = const [
      [1],
    ],
  });

  final Color? color;
  final Level level;
  final double ratio;
  final num amount;
  final double fraction;
  final List<String> tags;
  final Set<Color> colors;
  final Map<String, int> counts;
  final Map<Color, int> byColor;
  final dynamic anything;
  final Object? object;
  final int? nothing;
  final (int,) records;
  final void Function(Object?) callback;
  final List<List<int>> nested;

  int _private = 0;

  @JsonKey(includeToJson: true)
  int _asked = 0;

  Child? child;
  Schema? self;
}
