import 'annotation_models.dart';

class Marker {
  const Marker()
      : id = 0,
        label = null,
        tags = null,
        shade = null,
        inner = null,
        numbers = null;
  const Marker.of(
    this.id, {
    this.label,
    this.tags,
    this.shade,
    this.inner,
    this.numbers,
  });

  final int id;
  final String? label;
  final List<String>? tags;
  final Shade? shade;
  final Marker? inner;
  final Map<String, double>? numbers;
}
