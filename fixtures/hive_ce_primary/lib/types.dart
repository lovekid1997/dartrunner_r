import 'package:hive_ce/hive_ce.dart';

part 'types.g.dart';

@HiveType(typeId: 1)
class Simple(@HiveField(0) final int x, {@HiveField(1) final String? y, @HiveField(2, defaultValue: 5) var int z = 3});

@HiveType(typeId: 2)
class Mixed(this.a, @HiveField(4) final List<Simple> all, {super.key}) extends Keyed {
  @HiveField(1)
  final int a;
  @HiveField(7)
  double? later;
}

class Keyed({@HiveField(9) final String? key});

@HiveType(typeId: 3)
enum Level(final int code) {
  @HiveField(0)
  low(1),
  @HiveField(1, defaultValue: true)
  high(2),
}

@HiveType(typeId: 4)
class const Constant(@HiveField(0) final Level level, [@HiveField(1) final Set<int>? set]);

@HiveType(typeId: 5)
class Empty();
