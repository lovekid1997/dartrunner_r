// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'defaults.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Defaults _$DefaultsFromJson(Map json) => $checkedCreate(
      'Defaults',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const ['one_two', 'mode', 'child'],
        );
        final val = Defaults.make(
          $checkedConvert('one_two', (v) => (v as num).toInt()),
          $checkedConvert('mode', (v) => $enumDecodeNullable(_$ModeEnumMap, v)),
          $checkedConvert(
              'child', (v) => v == null ? null : Child.fromJson(v as Map)),
        );
        return val;
      },
      fieldKeyMap: const {'oneTwo': 'one_two'},
    );

const _$DefaultsFieldMap = <String, String>{
  'oneTwo': 'one_two',
  'mode': 'mode',
  'child': 'child',
};

Map<String, dynamic> _$DefaultsToJson(Defaults instance) => <String, dynamic>{
      'one_two': instance.oneTwo,
      if (_$ModeEnumMap[instance.mode] case final value?) 'mode': value,
      if (instance.child?.toJson() case final value?) 'child': value,
    };

const _$ModeEnumMap = {
  Mode.fastMode: 'fastMode',
  Mode.slowMode: 'slowMode',
};

Child _$ChildFromJson(Map json) => $checkedCreate(
      'Child',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const ['id'],
        );
        final val = Child.make(
          $checkedConvert('id', (v) => (v as num).toInt()),
        );
        return val;
      },
    );

const _$ChildFieldMap = <String, String>{
  'id': 'id',
};

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
      'id': instance.id,
    };

Generic<T> _$GenericFromJson<T>(
  Map json,
  T Function(Object? json) fromJsonT,
) =>
    $checkedCreate(
      'Generic',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const ['value'],
        );
        final val = Generic<T>.make(
          $checkedConvert('value', (v) => fromJsonT(v)),
        );
        return val;
      },
    );

const _$GenericFieldMap = <String, String>{
  'value': 'value',
};

Map<String, dynamic> _$GenericToJson<T>(
  Generic<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'value': toJsonT(instance.value),
    };

Overridden _$OverriddenFromJson(Map<String, dynamic> json) => Overridden(
      (json['oneTwo'] as num).toInt(),
      json['child'] == null
          ? null
          : Child.fromJson(json['child'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OverriddenToJson(Overridden instance) =>
    <String, dynamic>{
      'oneTwo': instance.oneTwo,
      'child': instance.child,
    };
