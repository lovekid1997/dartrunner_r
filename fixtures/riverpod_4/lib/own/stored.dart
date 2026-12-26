import 'package:riverpod_annotation/experimental/json_persist.dart';
import 'package:riverpod_annotation/experimental/persist.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stored.g.dart';

class Item {
  Item();
  factory Item.fromJson(Map<String, Object?> json) => Item();
}

@riverpod
@JsonPersist()
class Items extends _$Items {
  @override
  Future<Map<String, List<Item?>>> build() async => {};
}

@riverpod
@JsonPersist()
class ItemOf extends _$ItemOf {
  @override
  FutureOr<Item> build(int id, {required String name}) => Item();
}

@riverpod
@JsonPersist()
class Primitive extends _$Primitive {
  @override
  Future<Set<double>?> build(bool only) async => null;
}

class MyPersist implements RiverpodPersist {
  const MyPersist();
}

@riverpod
@MyPersist()
class Mine extends _$Mine {
  @override
  Future<num> build() async => 1;
}
