import 'package:json_annotation/json_annotation.dart';

part 'super_defaults.g.dart';

class Base {
  Base({this.a = 1.5, this.b = 2});
  final double a;
  final int b;
}

@JsonSerializable()
class Derived extends Base {
  Derived.make({required super.a, super.b});
}
