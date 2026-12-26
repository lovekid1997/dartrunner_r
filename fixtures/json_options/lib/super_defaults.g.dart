// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'super_defaults.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Derived _$DerivedFromJson(Map json) => $checkedCreate(
      'Derived',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const ['a', 'b'],
        );
        final val = Derived.make(
          a: $checkedConvert('a', (v) => (v as num).toDouble()),
          b: $checkedConvert('b', (v) => (v as num?)?.toInt() ?? 2),
        );
        return val;
      },
    );

const _$DerivedFieldMap = <String, String>{
  'a': 'a',
  'b': 'b',
};

Map<String, dynamic> _$DerivedToJson(Derived instance) => <String, dynamic>{
      'a': instance.a,
      'b': instance.b,
    };
