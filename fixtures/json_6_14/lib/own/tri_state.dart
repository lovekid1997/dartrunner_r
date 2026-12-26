import 'package:json_annotation/json_annotation.dart';

part 'tri_state.g.dart';

class Patch<T> {
  const Patch(this.value);
  factory Patch.fromJson(Object? json, T Function(Object? json) fromJsonT) => Patch(fromJsonT(json));
  final T? value;
  Object? toJson(Object? Function(T value) toJsonT) => value == null ? null : toJsonT(value as T);
}

Patch<DateTime>? _from(Object? json) => null;
Object? _to(Patch<DateTime>? value) => null;

@JsonSerializable()
class TriState {
  TriState({this.name, this.time, this.ints, this.date});

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  final Patch<String?>? name;
  @JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: _from, toJson: _to)
  final Patch<DateTime>? time;
  @JsonKey(explicitJsonNullWhenNonNullField: true, name: 'int list')
  final List<int>? ints;
  @JsonKey(explicitJsonNullWhenNonNullField: true)
  DateTime? date;
  @JsonKey(explicitJsonNullWhenNonNullField: true)
  int? later;
}

@JsonSerializable(checked: true, dateTimeUtc: true)
class CheckedTriState {
  CheckedTriState({this.name, this.at, required this.times});

  @JsonKey(explicitJsonNullWhenNonNullField: true)
  final Patch<int>? name;
  final DateTime? at;
  final Map<DateTime, DateTime> times;
  @JsonKey(explicitJsonNullWhenNonNullField: true)
  Uri? later;
}
