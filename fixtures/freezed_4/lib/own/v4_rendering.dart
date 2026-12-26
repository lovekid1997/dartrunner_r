import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'v4_types.dart' as p;
import 'v4_types.dart' show Bar, MaybeInt;
import 'v4_more.dart' show Baz;
import 'v4_more.dart' as m;

part 'v4_rendering.freezed.dart';

/// The types are written from the resolved type, not from the source.
@freezed
abstract class Rendered with _$Rendered {
  const factory Rendered({
    required p.Foo foo,
    required p.Bar bar,
    required m.Baz baz,
    required m.Qux qux,
    required math.Point<int> point,
    required p.MaybeInt maybe,
    required MaybeInt other,
    required p.Pairs<int> pairs,
    p.Callback? callback,
    required (int,) single,
    required (int, String) pair,
    required ({int a, String? b}) named,
    required (int, {bool flag})? mixed,
    required List raw,
    required Map < String , List<int?> > spaced,
    required void Function(int x, String, {required bool y, int? z}) run,
    required int Function([int start])? count,
    required Function() untyped,
    required Future<void> later,
    required Never Function() never,
    dynamic anything,
    Unknown? missing,
    List<Unknown>? missingItems,
  }) = _Rendered;
}

/// Only doc comments are copied, and a parameter with a default has none.
@freezed
abstract class Documented with _$Documented {
  const factory Documented(
    // a line comment
    int a,
    /// a doc comment
    int b,
    /** a block doc comment */
    int c, {
    /* a block comment */
    int? d,
    // before the doc comment
    /// the doc comment
    @Default(1) int e,
  }) = _Documented;
}

@freezed
sealed class Widened with _$Widened {
  const factory Widened.one({
    required int value,
    /// from the second case
    required p.Foo foo,
  }) = WidenedOne;
  const factory Widened.two({
    required double value,
    required p.Foo? foo,
  }) = WidenedTwo;
}

/// With one case, `copyWith` of the union calls a constructor.
@freezed
abstract class NamedOnly with _$NamedOnly {
  const factory NamedOnly.of(int a, {List<int>? items}) = _NamedOnly;
}

/// Here it calls `._()`.
@freezed
abstract class NamedWithPrivate with _$NamedWithPrivate {
  const NamedWithPrivate._();
  const factory NamedWithPrivate.of(int a) = _NamedWithPrivate;
}

@Freezed(copyWith: false)
abstract class NoCopy with _$NoCopy {
  const factory NoCopy(int a) = _NoCopy;
}

abstract class Tagged {
  const Tagged({required this.tag});
  final String tag;
}

/// A `super.` parameter of `._()` is a property of the base class.
@freezed
abstract class SuperTagged extends Tagged with _$SuperTagged {
  const SuperTagged._({required super.tag}) : super();
  const factory SuperTagged({required String tag, required int a}) =
      _SuperTagged;
}

/// A plain parameter of `._()` is not a field: the generated class has it.
@freezed
abstract class PlainPrivate with _$PlainPrivate {
  PlainPrivate._({int? a});
  factory PlainPrivate({int? a, int? b}) = _PlainPrivate;
}

/// A field of the class is not written again.
@freezed
abstract class OwnField with _$OwnField {
  OwnField._();
  factory OwnField({required int a, required int b}) = _OwnField;

  @override
  late final int a = 0;
}
