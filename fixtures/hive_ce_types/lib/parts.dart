import 'package:hive_ce/hive_ce.dart';

part 'parts_other.dart';
part 'parts.g.dart';

@HiveType(typeId: 60)
enum FirstEnum {
  @HiveField(0)
  a
}

class Custom extends HiveType {
  const Custom(int id) : super(typeId: id, adapterName: "Custom$id");
}

const custom = Custom(61);

@custom
class FirstClass {
  @HiveField(0)
  int? a;
}
