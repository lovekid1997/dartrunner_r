class Item(final int x, {final String? note}) {
  factory Item.fromJson(Map<String, dynamic> json) => Item(json['x'] as int);
  Map<String, dynamic> toJson() => {'x': x};
}

/// No `toJson`.
class Bare(final int x);

enum Level(final int code) {
  low(1),
  high(2);

  int toJson() => code;
}

enum Plain(final int code) { a(1) }

class Page<T>(final T value) {
  factory Page.fromJson(Map<String, dynamic> json, T Function(Object? json) read) => Page(read(json['value']));
}
