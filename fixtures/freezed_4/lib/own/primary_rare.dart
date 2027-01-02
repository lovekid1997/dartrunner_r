import 'package:freezed_annotation/freezed_annotation.dart';

import 'primary_plain.dart' as plain;

part 'primary_rare.freezed.dart';

typedef Ids = List<int>;

class Base<T>(final T value, {final List<T>? others, final Object? hidden}) {
  T get same => value;
}

/// The types of the superclass, with its type arguments.
@freezed
class Typed(super.value, {super.others, int? hidden}) extends Base<String> with _$Typed {
  this : super(hidden: hidden);
}

@freezed
class Own(super.value) extends Base<num> with _$Own {
  @override
  int get value => 1;
}

@unfreezed
class Loose(final int a, {required final String b}) with _$Loose;

@Freezed(makeCollectionsUnmodifiable: false)
class Changing(var int a, var String? b, {final Ids ids = const []}) with _$Changing {
  late final int c = a;
  int? d;
}

@freezed
class Slots(
  final int a, [
  Ids ids = const [1, 2],
  final String text = 'it is',
  Map<String, int> map = const {},
  double ratio = 1.5,
  final Ids? last,
]) with _$Slots;

/// With a static member and a doc
/// of two lines.
@freezed
abstract base class $Dollar<T>(final T $value, {final bool? other}) with _$$Dollar<T>, Mixin implements Comparable<int> {
  @override
  int compareTo(int o) => 0;
}

mixin Mixin {
  int get more => 2;
}

@freezed
class Equal(final int a) with _$Equal {
  @override
  bool operator ==(Object other) => true;
  @override
  int get hashCode => 1;
  @override
  String toString() => 'x';
}

@freezed
class _Private(final int a, final _Private? next) with _$Private;

const top = 3;

/// Constants with a name, in a place that `copyWith` keeps.
@freezed
class Constants([
  int a = top,
  final Duration b = Duration.zero,
  double c = double.infinity,
  Choice d = Choice.second,
  double e = 1,
  final int f = Constants.own,
  String g = plain.top,
  plain.Choice h = plain.Choice.other,
]) with _$Constants {
  static const own = 5;
}

enum Choice { first, second }
