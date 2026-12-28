import 'package:hive_ce/hive_ce.dart';

part 'typed.g.dart';

@HiveType(typeId: 200)
class Typed {
  @HiveField(0)
  int? a;
}
