import 'package:hive_ce/hive_ce.dart';

/// The members in an order that shows how each version numbers them.
class Person extends Being with Named {
  Person({required this.age, this.email = 'none', int? computed});

  int get computed => _computed;
  set computed(int value) => _computed = value;
  int _computed = 0;

  final int age;

  set onlySetter(int value) {}

  final String email;
  List<Person>? friends;

  @HiveField(99, defaultValue: 'annotated')
  String nick = '';

  int get onlyGetter => 1;

  late final DateTime once;

  set written(double value) => _written = value;
  double get written => _written;
  double _written = 0;

  Status status = Status.active;
}

class Being {
  bool alive = true;
  int legs = 2;
  final int fixed = 1;
}

mixin Named {
  String? name;
  Map<String, List<int>> tags = {};
}

enum Status {
  waiting,
  active,
  done;

  static const first = waiting;
  static const number = 1;
  Status get next => this;
}

class Added {
  Added(this.z, {this.a});
  final int z;
  final Set<int>? a;
  int m = 0;
}

class Empty {}
