import 'package:freezed_annotation/freezed_annotation.dart';

part 'primary_more.freezed.dart';

class Base(final int id, {final String? note});

/// `this.` and `super.`.
@freezed
class Assigned(this.a, {this.b, required this.c}) with _$Assigned {
  final int a;
  final String? b;

  /// see
  final List<int> c;
}

@freezed
class Child(super.id, final int k, {super.note}) extends Base with _$Child;

@freezed
class Gaps([final int first = 3, int second = 4, final bool third = true, String? fourth, final int? last])
    with _$Gaps;

@freezed
class Unstored(final int a, {int? b, String c = 'x'}) with _$Unstored {
  final String joined = '$b$c';
}

@freezed
class Nothing() with _$Nothing;

@freezed
class Named.make(final int a, {final int? b}) with _$Named;

/// The unnamed constructor is the one for `copyWith`.
@freezed
class Second.make(final int a) with _$Second {
  Second(int a) : this.make(a);
}

/// A union with a private primary constructor.
@freezed
sealed class Shape._({final int sides = 3}) with _$Shape {
  factory Shape.round(double radius) = Round;
  factory Shape.flat(double width, {@Default(4) int sides}) = Flat;
}

@freezed
abstract class Single._(final int a) with _$Single {
  const factory Single(int a, {String? b}) = _Single;
}

@Freezed(makeCollectionsUnmodifiable: false)
class Mutable(var int a, {final List<int>? b}) with _$Mutable;

@freezed
class Inferred(final a, {final b = 1}) with _$Inferred;

@freezed
class Body(final int a, {final Set<int> b = const {1}, final (int, {String c})? rec}) with _$Body {
  this : assert(a > 0);
  int get twice => a * 2;
  static const zero = 0;
  void run() {}
}
