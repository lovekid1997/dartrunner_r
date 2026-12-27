// The types of @With and @Implements are written as resolved types.
import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'decorator_mixins.dart' as p;

part 'decorator_types.freezed.dart';

mixin Plain<T> {}

mixin Bounded<T extends num> {}

mixin Two<K, V> {}

class Face<T> {}

typedef Alias = Face<int>;
typedef Generic<T> = Face<List<T>>;

const withPlain = With<Plain<int?>>();
const text = 'Plain<String>';

@freezed
class Raw with _$Raw {
  @With<Plain>()
  @With<Bounded>()
  @With<Two<int, String?>>()
  @Implements<Alias>()
  @Implements<Generic<int>>()
  @Implements<Comparable<math.Point>>()
  const factory Raw() = _Raw;
}

@freezed
class Prefixed with _$Prefixed {
  @With<p.Far>()
  @Implements<p.Interface<int>>()
  const factory Prefixed.one() = One;

  @withPlain
  @Implements.fromString('p.Interface<String>')
  const factory Prefixed.two() = Two2;

  @With.fromString(text)
  @With.fromString('Bounded' '<int>')
  const factory Prefixed.three() = Three;
}

@freezed
class Parameter<T> with _$Parameter<T> {
  @Implements.fromString('Face<T>')
  const factory Parameter(T a) = _Parameter<T>;
}
