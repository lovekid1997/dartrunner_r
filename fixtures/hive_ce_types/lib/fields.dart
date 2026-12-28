import 'package:hive_ce/hive_ce.dart';

part 'fields.g.dart';

@HiveType(typeId: 0)
class Empty {}

/// Without a setter and without a parameter, the field is only written.
@HiveType(typeId: 1, adapterName: 'OtherName')
class Mixed extends HiveObject {
  Mixed(this.first, int? unknown, {required this.named, this.optional = 3});

  @HiveField(0)
  final String first;

  @HiveField(5)
  String named;

  @HiveField(2)
  int? optional;

  @HiveField(3)
  double? later;

  @HiveField(4)
  late bool last;

  @HiveField(6)
  final int constant = 1;

  int ignored = 0;

  @HiveField(7)
  static int shared = 0;
}

/// The annotation is on accessors.
@HiveType(typeId: 2)
class Accessors {
  int _a = 0;

  @HiveField(1)
  int get a => _a;

  @HiveField(1)
  set a(int value) => _a = value;

  @HiveField(2)
  String get onlyGetter => '';

  @HiveField(3)
  set onlySetter(num? value) {}

  @HiveField(4)
  int get half => _a;
  set half(int value) => _a = value;
}

@HiveType(typeId: 3)
class _Private$Name_1 {
  @HiveField(0)
  // ignore: unused_field
  int? _hidden;
}

@HiveType(typeId: 4)
abstract class Abstract {
  factory Abstract(int number) => throw UnimplementedError('$number');

  @HiveField(0)
  abstract final int number;
}

@HiveType(typeId: 5)
class Positional {
  Positional([this.a, this.b = 1]) : c = 2;
  Positional.other(this.a, this.b, this.c);

  @HiveField(0)
  final int? a;
  @HiveField(1)
  final int b;
  @HiveField(255)
  int c;
}

/// The type of the parameter counts, not that of the field.
@HiveType(typeId: 6)
class OtherType {
  OtherType(int value) : value = value;

  @HiveField(0)
  num? value;
}

/// Two annotations: the field has the first.
@HiveType(typeId: 7)
@deprecated
class Several {
  @deprecated
  @HiveField(1)
  @HiveField(2)
  int? a;

  static const field = HiveField(9);

  @field
  int? b;
}

// ignore: unused_element
_Private$Name_1? _use;
