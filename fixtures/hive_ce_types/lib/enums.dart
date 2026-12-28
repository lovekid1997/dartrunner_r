import 'package:hive_ce/hive_ce.dart';

part 'enums.g.dart';

@HiveType(typeId: 30)
enum Plain {
  @HiveField(0)
  a,
  @HiveField(3)
  b,
  notSaved,
}

@HiveType(typeId: 31)
enum WithDefault {
  @HiveField(1)
  a,
  @HiveField(0, defaultValue: true)
  b,
  @HiveField(2, defaultValue: true)
  c,
  @HiveField(4, defaultValue: false)
  d,
}

@HiveType(typeId: 32, adapterName: 'MembersCodec')
enum Members {
  @HiveField(0)
  one(1),
  @HiveField(1)
  two(2);

  const Members(this.number);

  final int number;

  int get twice => number * 2;
}
