import 'package:freezed_annotation/freezed_annotation.dart';

import 'catalog.dart';

part 'events.freezed.dart';
part 'events.g.dart';

/// A freezed union with JSON: freezed and json_serializable work together.
@Freezed(unionKey: 'kind', unionValueCase: FreezedUnionCase.snake)
class ShopEvent with _$ShopEvent {
  const factory ShopEvent.bookAdded(Entry entry) = BookAdded;
  const factory ShopEvent.bookSold(
    Entry entry, {
    @JsonKey(name: 'sold_at') required DateTime soldAt,
    @Default(1) int count,
  }) = BookSold;

  factory ShopEvent.fromJson(Map<String, dynamic> json) =>
      _$ShopEventFromJson(json);
}
