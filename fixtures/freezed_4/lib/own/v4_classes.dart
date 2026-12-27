import 'package:freezed_annotation/freezed_annotation.dart';

part 'v4_classes.freezed.dart';

@freezed
class Inner with _$Inner {
  const Inner(this.value);
  @override
  final int value;
}

/// Deep copies of a class without factory constructors.
@freezed
class Holder with _$Holder {
  const Holder(this.inner, {this.maybe, required this.items, this.other = 0});
  final Inner inner;
  final Inner? maybe;

  /// a field doc
  // a field comment
  final List<int> items;
  // only a comment
  final int other;
}

/// The unstored optional parameters keep their place in `copyWith`.
@freezed
class Gaps with _$Gaps {
  const Gaps([
    int first = 3,
    this.second = 0,
    bool third = true,
    String fourth = 'x',
    int? fifth,
    this.sixth = 1.5,
    double seventh = 2.0,
    Object? eighth = null,
  ]);
  final int second;
  final double sixth;
}
