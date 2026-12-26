// A type with two import prefixes: freezed picks one of them at random, `drr`
// takes the first import. The matrix leaves this file out.
import 'package:freezed_annotation/freezed_annotation.dart';

import 'shapes.dart' as a;
import 'shapes_export.dart' as b;

part 'two_prefixes.freezed.dart';

@freezed
class TwoPrefixes with _$TwoPrefixes {
  const factory TwoPrefixes({
    required a.Shape first,
    required a.Box<b.Shape> box,
  }) = _TwoPrefixes;
}
