import 'package:freezed_annotation/freezed_annotation.dart';

part 'primary_plain.freezed.dart';

/// Without freezed.
class Base(final int id, {final String? note});

class const Point(final int x, final int y);

@freezed
class Inner(final int a, {final String? b}) with _$Inner;

@freezed
class const Leaf(final int value, [final List<int> all = const []]) with _$Leaf;

/// Deep copies of a primary constructor.
@freezed
class Holder(final Inner inner, {final Inner? maybe, required final Leaf leaf, final Point? point})
    with _$Holder;

/// A doc of the class.
@freezed
class Docs(
  /// a doc
  final int a, {
  // a comment
  @Deprecated('old') final int? b,
  /// with a default
  final String c = 'x',
}) with _$Docs;

@freezed
class Generic<T, S extends num>(final T value, {final S? size, final Map<String, T>? all})
    with _$Generic<T, S>;

@Freezed(copyWith: false)
class NoCopy(final int a, final Object? b) with _$NoCopy;

@Freezed(equal: false, toStringOverride: false)
class OnlyCopy(final int a, final double b) with _$OnlyCopy;

@freezed
class Functions(final int Function(String a)? f, final void Function() g, final dynamic d, final Object o)
    with _$Functions;

/// A class that uses others with primary constructors.
@freezed
abstract class Uses with _$Uses {
  const factory Uses(Inner inner, Leaf? leaf, Holder holder, {@Default(Point(1, 2)) Point p}) = _Uses;
}

@freezed
class Many(
  final int a1, final int a2, final int a3, final int a4, final int a5, final int a6, final int a7,
  final int a8, final int a9, final int a10, final int a11, final int a12, final int a13, final int a14,
  final int a15, final int a16, final int a17, final int a18, final int a19, final int a20, final int a21,
) with _$Many;

enum Choice(final int code) {
  first(1),
  second(2);

  static const other = first;
}

const top = 'text';

@freezed
class Defaults(final int a, {
  final Choice choice = Choice.second,
  final Choice other = Choice.other,
  final String text = top,
  final double ratio = 1,
  final Duration time = Duration.zero,
  final List<double> list = const [1, 2.5],
  final Map<String, List<int>> map = const {'a': [1], 'b': []},
  final Set<bool> set = const {true},
}) with _$Defaults;
