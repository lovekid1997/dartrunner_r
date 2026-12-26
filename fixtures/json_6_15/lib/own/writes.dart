import 'package:json_annotation/json_annotation.dart';

part 'writes.g.dart';

@JsonSerializable(
  createPerFieldToJson: true,
  genericArgumentFactories: true,
  includeIfNull: false,
)
class Named<T, U extends Object> {
  Named(this.Object, this.value, this.other, this.any);

  final int Object;
  final T value;
  final U other;
  final dynamic any;
}

@JsonSerializable(createPerFieldToJson: true)
class Hidden {
  Hidden(this.Object, this.any);

  final int Object;
  final dynamic any;
  num? rest;

  @JsonKey(includeToJson: false, includeFromJson: false)
  String skipped = '';
}

@JsonSerializable(createPerFieldToJson: true)
class Fields {
  Fields(this.record);

  final (int, String)? record;
}

class Value {
  Value.fromJson(String? json);
  String toJson() => '';
}

@JsonSerializable(genericArgumentFactories: true)
class Patch<T> {
  Patch(this.value, this.item, this.list);

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  final int? value;

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  final T? item;

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  final List<int>? list;

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  Value? wrapped;
}
