import 'package:riverpod_annotation/experimental/json_persist.dart';
import 'package:riverpod_annotation/experimental/persist.dart' as persist;
import 'package:riverpod_annotation/riverpod_annotation.dart' as r;

part 'stored.g.dart';

@r.riverpod
@JsonPersist()
class Items extends _$Items {
  @override
  Future<List<int>> build() async => [];
}

@r.riverpod
@JsonPersist()
class ItemOf extends _$ItemOf {
  @override
  int build(int id) => id;
}

class Uses {
  persist.PersistOptions? options;
}
