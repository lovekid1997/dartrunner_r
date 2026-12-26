// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'duplicate_keys.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Twice _$TwiceFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['a'], requiredKeys: const ['a']);
  return Twice((json['a'] as num).toInt(), (json['a'] as num).toInt());
}

Map<String, dynamic> _$TwiceToJson(Twice instance) => <String, dynamic>{
  'a': instance.a,
};
