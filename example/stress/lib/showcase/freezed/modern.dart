// Dart 3: a sealed union and record fields.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'modern.freezed.dart';

@freezed
sealed class Delivery with _$Delivery {
  const factory Delivery.pickup((int, int) shelf) = Pickup;
  const factory Delivery.parcel(({String city, String street}) address) = Parcel;
}
