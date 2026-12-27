// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keys.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Allowed _$AllowedFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['a', 'doubled', '_secret'],
    requiredKeys: const ['a'],
  );
  return Allowed((json['a'] as num).toInt());
}

Map<String, dynamic> _$AllowedToJson(Allowed instance) => <String, dynamic>{
  'a': instance.a,
  'doubled': instance.doubled,
  '_secret': instance._secret,
};

Map<String, dynamic> _$NoFactoryToJson(NoFactory instance) => <String, dynamic>{
  'a': instance.a,
  '_secret': instance._secret,
};
