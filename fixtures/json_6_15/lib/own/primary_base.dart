import 'package:json_annotation/json_annotation.dart';

/// Fields of primary constructors in another library.
class Base(final int id, {@JsonKey(name: 'remark') final String? note, var bool flag = false});

class const Point(final int x, final int y) {
  factory Point.fromJson(Map<String, dynamic> json) => Point(json['x'] as int, json['y'] as int);
  Map<String, dynamic> toJson() => {'x': x, 'y': y};
}

mixin Named {
  String get label => 'a';
  @JsonKey(includeToJson: true)
  String get shown => 'b';
}

enum Level(final int code, {final String text = ''}) {
  low(1),
  @JsonValue('unused')
  high(2, text: 'x'),
}
