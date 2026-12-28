import 'dart:typed_data';

import 'package:hive_ce/hive_ce.dart';

part 'defaults.g.dart';

enum Color { red, green }

class Point {
  const Point(this.x, [this.y = 0]);
  const Point.named({this.y = 0, this.x = 0});

  static const zero = Point(0);
  static const _hidden = Point(7);

  final int x;
  final int y;
}

class Tree {
  const Tree({this.children = const [], this.at, this.color, this.name});
  const Tree._() : this(name: 'private');

  final List<Tree> children;
  final Point? at;
  final Color? color;
  final String? name;
}

const top = Tree._();
const number = 42;
int compute() => 1;

class Statics {
  static int compute() => 2;
}

@HiveType(typeId: 40)
class Defaults {
  Defaults({this.first = 1, required this.map, this.list = const []});

  @HiveField(0, defaultValue: 5)
  int first;
  @HiveField(1, defaultValue: {'a': 1, r'b$': null})
  Map<String, int?> map;
  @HiveField(2, defaultValue: [])
  final List<String> list;
  @HiveField(3, defaultValue: ['it\'s', "\"it's\"", r'$x', '\n\$\u0001', '\\'])
  List<String>? strings;
  @HiveField(4, defaultValue: null)
  String? none;
  @HiveField(5, defaultValue: 1.0)
  double? one;
  @HiveField(6, defaultValue: 1e30)
  double? large;
  @HiveField(7, defaultValue: 1.5e-9)
  double? small;
  @HiveField(8, defaultValue: -0.0)
  double? zero;
  @HiveField(9, defaultValue: [double.nan, double.infinity, double.negativeInfinity])
  List<double>? special;
  @HiveField(10, defaultValue: true)
  bool? flag;
  @HiveField(11, defaultValue: {1, 2})
  Set<int>? set;
  @HiveField(12, defaultValue: <int>{})
  Set<int>? emptySet;
  @HiveField(13, defaultValue: <String, int>{})
  Map<String, int>? emptyMap;
  @HiveField(14, defaultValue: number)
  int? constant;
  @HiveField(15, defaultValue: -3)
  int? negative;
  @HiveField(16, defaultValue: 3)
  double? integer;
}

@HiveType(typeId: 41)
class Objects {
  @HiveField(0, defaultValue: Color.green)
  Color? color;
  @HiveField(1, defaultValue: Point(1, 2))
  Point? point;
  @HiveField(2, defaultValue: Point.zero)
  Point? zero;
  @HiveField(3, defaultValue: Point.named(y: 1, x: 2))
  Point? named;
  @HiveField(4, defaultValue: Point(7))
  Point? hidden;
  @HiveField(5,
      defaultValue: Tree(name: 'a', children: [
        Tree(color: Color.red, at: Point.named(y: 5, x: 6)),
        Tree(at: Point(3)),
      ]))
  Tree? tree;
  @HiveField(6, defaultValue: top)
  Tree? private;
  @HiveField(7, defaultValue: compute)
  int Function()? function;
  @HiveField(8, defaultValue: Statics.compute)
  int Function()? method;
  @HiveField(9, defaultValue: {
    Color.red: [Color.green],
    Color.green: <Color>[],
  })
  Map<Color, List<Color>>? colors;
  @HiveField(10, defaultValue: Duration(seconds: 3))
  Duration? duration;
  @HiveField(11, defaultValue: [1, 2])
  Uint8List? bytes;
  @HiveField(12, defaultValue: Duration.zero)
  Duration? noTime;
}
