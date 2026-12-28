import 'converters.dart';

class Model {
  Model({
    required this.color,
    this.maybe,
    this.colors = const [],
    this.set = const {},
    this.map,
    this.keys = const {},
  });

  final Color color;
  final Color? maybe;
  final List<Color> colors;
  final Set<Color?> set;
  final Map<String, List<Color>>? map;
  final Map<Color, int> keys;
  Iterable<Color>? lazy;
  Point? point;
  List<List<int>> plain = [];
  Wrapped<Color>? wrapped;
  Wrapped<int> numbers = Wrapped([]);
  Pair<int, String>? pair;
  Pair<int, int>? otherPair;
  Map<int, Wrapped<double?Function()>> functions = {};
}
