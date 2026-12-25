import 'package:freezed_annotation/freezed_annotation.dart';

part 'only_2_2.freezed.dart';

/// `copyWith` of [Holder] still has a deep copy for this class, which does
/// not compile.
@Freezed(copyWith: false)
class WithoutCopy with _$WithoutCopy {
  const factory WithoutCopy(int id) = _WithoutCopy;
}

@freezed
class Item<T> with _$Item<T> {
  const factory Item(T value) = _Item<T>;
}

@freezed
class Holder with _$Holder {
  const factory Holder({
    required WithoutCopy without,
    required Item<Missing> missing,
    required void Function(Missing value) callback,
    required List<Map<String, Missing>>? nested,
  }) = _Holder;
}

/// Not an expression body, but it ends with `;`.
@freezed
class Redirected with _$Redirected {
  const factory Redirected(int id) = _Redirected;

  factory Redirected.fromJson(Map<String, dynamic> json) = _Redirected.fromJson;
}
