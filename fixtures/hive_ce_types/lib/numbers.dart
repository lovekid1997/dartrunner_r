import 'package:hive_ce/hive_ce.dart';

part 'numbers.g.dart';

const limit = 10;

class Base {
  const Base({this.inherited = 7, this.other});
  @HiveField(8)
  final int inherited;
  @HiveField(9)
  final int? other;
}

/// The default values of the constructor, also of `super` parameters.
@HiveType(typeId: 110)
class Numbers extends Base {
  const Numbers(
    this.a, {
    this.b = 1.5,
    this.c = limit * 2,
    this.d = const [1, 2],
    this.e = const {'a': 1},
    this.f,
    this.g = 'it\'s',
    this.h = const Duration(seconds: 1),
    super.inherited,
    super.other = 3,
  });

  @HiveField(5)
  final int a;
  @HiveField(4)
  final double b;
  @HiveField(3)
  final num c;
  @HiveField(2, defaultValue: [5])
  final List<int> d;
  @HiveField(1)
  final Map<String, int>? e;
  @HiveField(0)
  final double? f;
  @HiveField(6)
  final String g;
  @HiveField(7)
  final Duration h;
}

/// Neither a setter nor a parameter: nothing is saved.
@HiveType(typeId: 111)
class Nothing {
  @HiveField(0)
  final int a = 1;
  @HiveField(1)
  int get b => 1;
}

@HiveType(typeId: 112)
class OnlyIgnored {
  OnlyIgnored(int other);

  int? notSaved;
}

@HiveType(typeId: 113)
enum Shapes implements Comparable<Shapes> {
  @HiveField(2)
  round,
  @HiveField(1)
  square;

  @HiveField(5)
  static const fallback = Shapes.round;

  @HiveField(7)
  static const number = 1;

  Shapes get next => square;

  @override
  int compareTo(Shapes other) => 0;
}
