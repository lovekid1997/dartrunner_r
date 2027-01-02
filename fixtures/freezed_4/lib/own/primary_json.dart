import 'package:freezed_annotation/freezed_annotation.dart';

import 'primary_plain.dart';

part 'primary_json.freezed.dart';
part 'primary_json.g.dart';

enum Level(final int code) {
  @JsonValue('l')
  low(1),
  high(2),
}

@freezed
@JsonSerializable()
class Item(final int id, {@JsonKey(name: 'n') final String? name, final Level level = Level.low}) with _$Item {
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
  Map<String, dynamic> toJson() => _$ItemToJson(this);
}

/// The cases have factories, the fields of `._` a primary constructor.
@freezed
sealed class Event._({final String by = 'me', final DateTime? at}) with _$Event {
  factory Event.added(Item item, {@Default("you") String by}) = Added;
  factory Event.removed(int id, {DateTime? at}) = Removed;
  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}

@freezed
abstract class Order with _$Order {
  const factory Order(Item item, List<Item> others, {@Default(Level.high) Level level}) = _Order;
  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

/// Only in a field.
@freezed
abstract class Shown with _$Shown {
  const factory Shown(Inner inner, Leaf leaf) = _Shown;
}
