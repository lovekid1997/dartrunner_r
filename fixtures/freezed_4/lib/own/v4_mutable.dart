import 'package:freezed_annotation/freezed_annotation.dart';

part 'v4_mutable.freezed.dart';

/// `@unfreezed` can have mutable fields and setters.
@unfreezed
class Changing with _$Changing {
  Changing._();
  factory Changing({required int a}) = _Changing;

  int counter = 0;

  set double(int value) => counter = value * 2;
}

/// 4.0.0 also checks the parameters when `copyWith` is off.
@Freezed(copyWith: false)
class NoCopyClass with _$NoCopyClass {
  const NoCopyClass(int unstored, this.items);
  final Set<int> items;
}
