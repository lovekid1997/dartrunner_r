// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tri_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TriState _$TriStateFromJson(Map<String, dynamic> json) => TriState(
  name: !json.containsKey('name')
      ? null
      : Patch<String?>.fromJson(json['name'], (value) => value as String?),
  time: !json.containsKey('time') ? null : _from(json['time']),
  ints: !json.containsKey('int list')
      ? null
      : (json['int list'] as List<dynamic>?)
            ?.map((e) => (e as num).toInt())
            .toList(),
  date: !json.containsKey('date')
      ? null
      : DateTime.parse(json['date'] as String),
)..later = !json.containsKey('later') ? null : (json['later'] as num?)?.toInt();

Map<String, dynamic> _$TriStateToJson(TriState instance) => <String, dynamic>{
  if (instance.name case final value?) 'name': value.toJson((value) => value),
  if (instance.time case final value?) 'time': _to(value),
  if (instance.ints case final value?) 'int list': value,
  if (instance.date case final value?) 'date': value.toIso8601String(),
  if (instance.later case final value?) 'later': value,
};

CheckedTriState _$CheckedTriStateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CheckedTriState', json, ($checkedConvert) {
      final val = CheckedTriState(
        name: $checkedConvert(
          'name',
          (v) => !json.containsKey('name')
              ? null
              : Patch<int>.fromJson(v, (value) => (value as num).toInt()),
        ),
        at: $checkedConvert(
          'at',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        times: $checkedConvert(
          'times',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(DateTime.parse(k), DateTime.parse(e as String)),
          ),
        ),
      );
      $checkedConvert(
        'later',
        (v) => val.later = !json.containsKey('later')
            ? null
            : Uri.parse(v as String),
      );
      return val;
    });

Map<String, dynamic> _$CheckedTriStateToJson(
  CheckedTriState instance,
) => <String, dynamic>{
  if (instance.name case final value?) 'name': value.toJson((value) => value),
  'at': instance.at?.toUtc().toIso8601String(),
  'times': instance.times.map(
    (k, e) => MapEntry(k.toIso8601String(), e.toUtc().toIso8601String()),
  ),
  if (instance.later case final value?) 'later': value.toString(),
};
