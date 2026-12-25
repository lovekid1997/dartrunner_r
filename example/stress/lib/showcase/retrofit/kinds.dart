// Enums and constants that annotations use. This library must not have public
// constants: the generator then writes a `Marker` by its constructor.

enum Finish { paper, cloth }

enum Tone {
  soft;

  Map<String, dynamic> toJson() => {};
}

enum Parsed {
  yes;

  factory Parsed.fromJson(Object? json) => yes;
}

class Marker {
  const Marker()
      : id = 0,
        label = null,
        tags = null,
        finish = null,
        inner = null;
  const Marker.of(this.id, {this.label, this.tags, this.finish, this.inner});

  final int id;
  final String? label;
  final List<String>? tags;
  final Finish? finish;
  final Marker? inner;
}
