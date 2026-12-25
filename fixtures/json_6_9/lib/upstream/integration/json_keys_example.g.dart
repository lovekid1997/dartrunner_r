// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'json_keys_example.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Model _$ModelFromJson(Map<String, dynamic> json) => Model(
      firstName: json['first-name'] as String,
      lastName: json['LAST_NAME'] as String,
    );

abstract final class _$ModelJsonKeys {
  static const String firstName = 'first-name';
  static const String lastName = 'LAST_NAME';
}

Map<String, dynamic> _$ModelToJson(Model instance) => <String, dynamic>{
      'first-name': instance.firstName,
      'LAST_NAME': instance.lastName,
    };
