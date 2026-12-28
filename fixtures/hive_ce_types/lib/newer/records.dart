import 'package:hive_ce/hive_ce.dart';

part 'records.g.dart';

@HiveType(typeId: 80)
final class Records {
  @HiveField(0)
  (int, String?)? a;
  @HiveField(1)
  ({int? a, String b}) b = (a: 1, b: '');
  @HiveField(2)
  List<(int?,)>? c;
}

@HiveType(typeId: 81)
sealed class Sealed {
  factory Sealed() => throw UnimplementedError();
}
