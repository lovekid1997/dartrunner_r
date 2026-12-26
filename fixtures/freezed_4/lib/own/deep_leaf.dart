import 'package:freezed_annotation/freezed_annotation.dart';

part 'deep_leaf.freezed.dart';

@freezed
class Leaf with _$Leaf {
  const factory Leaf(int a) = _Leaf;
}

@freezed
class Box<T> with _$Box<T> {
  const factory Box(T value) = _Box<T>;
}

@Freezed(copyWith: false)
class NoCopy with _$NoCopy {
  const factory NoCopy(int a) = _NoCopy;
}

@freezed
class Both with _$Both {
  const factory Both.left(Leaf leaf) = Left;
  const factory Both.right(Leaf leaf, Box<int>? box) = Right;
}
