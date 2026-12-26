import 'package:json_annotation/json_annotation.dart';

part 'defaults.g.dart';

const flag = true;

@JsonSerializable()
class Conditional {
  Conditional({
    this.a = flag ? 1 : 2,
    this.b = flag ? 'x?y:z' : 'w',
    this.c = 'a ? b : c',
    this.d = const {'k': flag ? 1 : 2},
    this.e = (flag ? 1 : 2) + 1,
  });

  final int a;
  final String b;
  final String c;
  final Map<String, int> d;
  final int e;
}

@JsonSerializable()
class Records {
  Records({
    this.one = const (1,),
    this.list = const [('a',)],
    this.two = const (1, 'b'),
    this.kept = const [1],
    this.nested = const (name: (2,), other: true),
  });

  final (int,) one;
  final List<(String,)> list;
  final (int, String) two;
  final List<int> kept;
  final ({(int,) name, bool other}) nested;

  @JsonKey(defaultValue: (3,))
  (int,)? fromKey;

  @JsonKey(defaultValue: (4, name: 'n'))
  (int, {String name})? both;

  (int,)? optional;

  () empty = ();

  ()? maybeEmpty;
}

@JsonSerializable()
class MapDefault {
  MapDefault();

  @JsonKey(defaultValue: {1: 'a', 2: 'b'})
  Map<int, String> numbers = {};
}
