import 'dart:math';

import 'package:json_annotation/json_annotation.dart';

part 'sdk_fields.g.dart';

/// Fields of a class of the Dart SDK, where the original knows no place.
@JsonSerializable(createFactory: false)
class ParseProblem extends FormatException {
  ParseProblem(this.line) : super('');
  final int line;
  @override
  int? get offset => 1;
}

@JsonSerializable(createFactory: false)
class Unchanged extends FormatException {
  Unchanged(this.zero, this.one) : super('');
  final int zero;
  final int one;
}

mixin Sized {
  int size = 1;
}

@JsonSerializable(createFactory: false)
class Place extends Point<int> with Sized {
  Place(super.x, super.y);
  int z = 0;
}
