import 'package:freezed_annotation/freezed_annotation.dart';

import 'shapes_export.dart' as exported;
import 'types.dart';

part 'common_types.freezed.dart';

@freezed
class Common with _$Common {
  const factory Common.a({
    required int number,
    required Dog pet,
    required List<Dog> pets,
    required String? text,
    required Names names,
    required exported.Shape shape,
    required int onlyA,
    required Ids ids,
  }) = CommonA;
  const factory Common.b({
    required double number,
    required Cat pet,
    required List<Cat> pets,
    required String text,
    required Names names,
    required exported.Shape shape,
    required Ids ids,
  }) = CommonB;
}

@Freezed(equal: false, toStringOverride: false)
class Plain with _$Plain {
  const factory Plain(int a) = _Plain;
}

@Freezed(copyWith: false, when: FreezedWhenOptions.none)
class NoCopy with _$NoCopy {
  const factory NoCopy.one(int a) = _One;
  const factory NoCopy.two(int a) = _Two;
}

@unfreezed
class Mutable with _$Mutable {
  factory Mutable({required String name, required final int id, List<int>? l}) =
      _Mutable;
}

class CustomBase {
  @override
  String toString() => 'custom';
}

@freezed
class Generic<T extends Object, K> with _$Generic<T, K> {
  @Assert('items.isNotEmpty', 'no items')
  @Implements<Animal>()
  const factory Generic(List<T> items, {K? key}) = _Generic<T, K>;
}
