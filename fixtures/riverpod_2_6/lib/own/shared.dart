import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared.freezed.dart';
part 'shared.g.dart';

@freezed
class Item with _$Item {
  const factory Item({required String name}) = _Item;
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}

@riverpod
Future<Item> item(Ref ref, Item other) async => other;

@riverpod
class Items extends _$Items {
  @override
  List<Item> build(_Item hidden, [Item initial = const Item(name: 'x')]) => [];
}
