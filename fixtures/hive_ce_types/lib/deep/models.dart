import 'package:hive_ce/hive_ce.dart';

part 'models.g.dart';

@HiveType(typeId: 101)
class Model {
  @HiveField(0)
  int? a;
}

class Box<T> {}

class Both {}

class Item extends HiveObject {}

enum Kind { a, b }

typedef Alias = Box<String>;
