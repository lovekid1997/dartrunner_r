// `copyWith` of classes from other files.
import 'package:freezed_annotation/freezed_annotation.dart';

import 'deep_leaf.dart' as d;
import 'deep_leaf.dart' show Box;

part 'deep_copies.freezed.dart';

typedef LeafAlias = d.Leaf;
typedef BoxOf<T> = Box<List<T>>;

@freezed
class Deep with _$Deep {
  const factory Deep(
    d.Leaf leaf,
    d.Leaf? maybe,
    LeafAlias alias,
    LeafAlias? maybeAlias,
    BoxOf<int> boxAlias, {
    required Box<d.Leaf> box,
    Box<Map<String, d.Leaf?>>? nested,
    required d.NoCopy none,
    required d.Both both,
    d.Both? maybeBoth,
    required Deep? self,
    required List<d.Leaf> list,
  }) = _Deep;
}

@freezed
class DeepUnion<T extends Object> with _$DeepUnion<T> {
  const factory DeepUnion.a(d.Leaf leaf, Box<T> box) = DeepA<T>;
  const factory DeepUnion.b(d.Leaf leaf, Box<T>? box) = DeepB<T>;
  const factory DeepUnion.c(d.Leaf? leaf, Box<T> box, int c) = DeepC<T>;
}
