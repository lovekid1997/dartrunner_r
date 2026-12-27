// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maps.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Maps _$MapsFromJson(Map<String, dynamic> json) => Maps()
  ..objects = json['objects'] as Map<String, dynamic>
  ..dynamics = Map<String, int>.from(json['dynamics'] as Map)
  ..lists = (json['lists'] as Map?)?.map(
    (k, e) => MapEntry(
      k as Object,
      (e as List<dynamic>).map((e) => (e as num).toInt()).toList(),
    ),
  )
  ..doubles = (json['doubles'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  )
  ..dates = (json['dates'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(DateTime.parse(k), (e as num).toInt()),
  );

Map<String, dynamic> _$MapsToJson(Maps instance) => <String, dynamic>{
  'objects': instance.objects,
  'dynamics': instance.dynamics,
  'lists': instance.lists,
  'doubles': instance.doubles,
  'dates': instance.dates.map((k, e) => MapEntry(k.toIso8601String(), e)),
};

AnyMaps _$AnyMapsFromJson(Map json) => AnyMaps()
  ..objects = Map<Object, int>.from(json['objects'] as Map)
  ..dynamics = Map<dynamic, int>.from(json['dynamics'] as Map)
  ..lists = (json['lists'] as Map).map(
    (k, e) => MapEntry(
      k as String,
      (e as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
    ),
  );

Map<String, dynamic> _$AnyMapsToJson(AnyMaps instance) => <String, dynamic>{
  'objects': instance.objects,
  'dynamics': instance.dynamics,
  'lists': instance.lists,
};

UtcKeys _$UtcKeysFromJson(Map<String, dynamic> json) => UtcKeys()
  ..dates = (json['dates'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(DateTime.parse(k), (e as num).toInt()),
  )
  ..both = (json['both'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(DateTime.parse(k), DateTime.parse(e as String)),
  );

Map<String, dynamic> _$UtcKeysToJson(UtcKeys instance) => <String, dynamic>{
  'dates': instance.dates.map(
    (k, e) => MapEntry(k.toUtc().toIso8601String(), e),
  ),
  'both': instance.both?.map(
    (k, e) =>
        MapEntry(k.toUtc().toIso8601String(), e.toUtc().toIso8601String()),
  ),
};
