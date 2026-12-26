import 'package:json_annotation/json_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shared.g.dart';

@JsonSerializable()
class Item {
  const Item({required this.name});
  final String name;
}

@riverpod
Future<Item> item(Ref ref, Item other) async => other;

@riverpod
class Items extends _$Items {
  @override
  List<Item> build([Item initial = const Item(name: 'x')]) => [];
}
