import 'package:hive_ce/hive_ce.dart';

import 'bases.dart';

part 'inheritance.g.dart';

mixin M1 {
  @HiveField(20)
  int m1 = 0;

  @HiveField(21)
  int both = 0;
}

mixin M2 on Base<int> {
  @HiveField(22)
  int? m2;

  @HiveField(23)
  int both = 0;
}

abstract class Interface {
  @HiveField(30)
  int get fromInterface;

  @HiveField(31)
  int get another;
}

class Middle extends Base<int> {
  Middle(int id) : super(id);

  @HiveField(3)
  String middle = '';

  @HiveField(4)
  int overridden = 0;
}

/// The order: own fields, super classes from the nearest, interfaces, mixins.
/// Only the class, its mixins and its super classes have the annotation.
@HiveType(typeId: 20)
class Child extends Middle with M1, M2 implements Interface {
  Child(int id, {required this.own}) : super(id);

  @HiveField(1)
  final int own;

  /// Without the annotation, it is not saved.
  @override
  int overridden = 0;

  @override
  int get fromInterface => 0;

  @override
  @HiveField(32)
  int get another => 0;
}

@HiveType(typeId: 21)
class SuperParameters extends Base<String> {
  SuperParameters(super.id, {super.name});
}

@HiveType(typeId: 22)
class Application = Middle with M1;

@HiveType(typeId: 23)
class SetterBelow extends Base<List<int>> {
  SetterBelow(List<int> id) : super(id);

  @override
  @HiveField(9)
  set name(String? value) {}
}
