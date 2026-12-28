import 'package:hive_ce/hive_ce.dart';

part 'in_test.g.dart';

@HiveType(typeId: 120, adapterName: 'ATestAdapter')
class InTest {
  @HiveField(0)
  int? a;
}
