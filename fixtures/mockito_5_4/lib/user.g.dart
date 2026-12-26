// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Plain _$PlainFromJson(Map<String, dynamic> json) => Plain(
      (json['id'] as num).toInt(),
      User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlainToJson(Plain instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
    };

_$MemberImpl _$$MemberImplFromJson(Map<String, dynamic> json) => _$MemberImpl(
      name: json['name'] as String,
      age: (json['age'] as num?)?.toInt(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$MemberImplToJson(_$MemberImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'age': instance.age,
      'tags': instance.tags,
      'runtimeType': instance.$type,
    };

_$GuestImpl _$$GuestImplFromJson(Map<String, dynamic> json) => _$GuestImpl(
      DateTime.parse(json['since'] as String),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$GuestImplToJson(_$GuestImpl instance) =>
    <String, dynamic>{
      'since': instance.since.toIso8601String(),
      'runtimeType': instance.$type,
    };
