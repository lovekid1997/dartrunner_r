// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'freezed_classes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_User _$$_UserFromJson(Map<String, dynamic> json) => _$_User(
      id: json['id'] as String,
      name: json['display_name'] as String?,
      age: json['age'] as int? ?? 0,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
      kind: $enumDecodeNullable(_$KindEnumMap, json['kind']) ?? Kind.small,
      scores: (json['scores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as int),
      ),
    );

Map<String, dynamic> _$$_UserToJson(_$_User instance) => <String, dynamic>{
      'id': instance.id,
      'display_name': instance.name,
      'age': instance.age,
      'tags': instance.tags,
      'kind': _$KindEnumMap[instance.kind]!,
      'scores': instance.scores,
    };

const _$KindEnumMap = {
  Kind.small: 'small',
  Kind.large: 'large',
};

_$Circle _$$CircleFromJson(Map<String, dynamic> json) => _$Circle(
      (json['the_radius'] as num).toDouble(),
      json['owner'] == null
          ? null
          : User.fromJson(json['owner'] as Map<String, dynamic>),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$CircleToJson(_$Circle instance) => <String, dynamic>{
      'the_radius': instance.theRadius,
      'owner': instance.owner?.toJson(),
      'runtimeType': instance.$type,
    };

_$Square _$$SquareFromJson(Map<String, dynamic> json) => _$Square(
      (json['side'] as num).toDouble(),
      (json['users'] as List<dynamic>)
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$SquareToJson(_$Square instance) => <String, dynamic>{
      'side': instance.side,
      'users': instance.users,
      'runtimeType': instance.$type,
    };

_$_Page<T> _$$_PageFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$_Page<T>(
      (json['items'] as List<dynamic>).map(fromJsonT).toList(),
      next: json['next'] as int?,
    );

Map<String, dynamic> _$$_PageToJson<T>(
  _$_Page<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'items': instance.items.map(toJsonT).toList(),
      'next': instance.next,
    };
