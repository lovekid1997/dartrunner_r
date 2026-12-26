// Annotations that are constants, or have constants inside.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'annotation_constants.freezed.dart';

const base = Freezed(equal: false, copyWith: false, toStringOverride: true);
const same = base;
const flag = 1 > 2;
const options = FreezedMapOptions(map: true, maybeMap: flag);
const condition = 'a > 0';
const Object hidden = Freezed(copyWith: false);

class Holder {
  static const inside = Freezed(when: FreezedWhenOptions.none);
}

@same
class Same with _$Same {
  const factory Same(int a) = _Same;
}

@Holder.inside
class Static with _$Static {
  const factory Static.a(int a) = StaticA;
  const factory Static.b(int a) = StaticB;
}

@hidden
class Hidden with _$Hidden {
  const factory Hidden(int a) = _Hidden;
}

@Freezed(copyWith: flag, equal: !flag, map: options, unionKey: r"$ty'pe")
class Computed with _$Computed {
  const factory Computed.a(int a) = ComputedA;
  const factory Computed.b(int a) = ComputedB;
}

@freezed
class Asserts with _$Asserts {
  @Assert(condition)
  @Assert('a > 1', null)
  @Assert('a < 10', 'less' ' than')
  @Assert('a != 5', condition)
  const factory Asserts(int a) = _Asserts;
}
