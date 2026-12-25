// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collections.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
      json['id'] as int,
    );

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
      'id': instance.id,
    };

Lists _$ListsFromJson(Map<String, dynamic> json) => Lists(
      (json['ints'] as List<dynamic>).map((e) => e as int).toList(),
      (json['maybeInts'] as List<dynamic>?)?.map((e) => e as int?).toList(),
      (json['strings'] as List<dynamic>).map((e) => e as String).toList(),
      (json['doubles'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      json['dynamics'] as List<dynamic>,
      (json['objects'] as List<dynamic>).map((e) => e as Object).toList(),
      json['nullables'] as List<dynamic>,
      json['rawList'] as List<dynamic>,
      (json['names'] as List<dynamic>).map((e) => e as String).toSet(),
      (json['maybeSet'] as List<dynamic>?)?.map((e) => e as int).toSet(),
      (json['iterable'] as List<dynamic>).map((e) => e as int),
      (json['dates'] as List<dynamic>)
          .map((e) => e == null ? null : DateTime.parse(e as String)),
      (json['durations'] as List<dynamic>)
          .map((e) => Duration(microseconds: e as int))
          .toSet(),
      (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['maybeItems'] as List<dynamic>?)
          ?.map((e) =>
              e == null ? null : Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['colors'] as List<dynamic>)
          .map((e) => (e as List<dynamic>)
              .map((e) => $enumDecode(_$ColorEnumMap, e))
              .toList())
          .toList(),
      bigs: (json['bigs'] as List<dynamic>?)
          ?.map((e) => BigInt.parse(e as String))
          .toList(),
      uris: (json['uris'] as List<dynamic>?)
              ?.map((e) => Uri.parse(e as String))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ListsToJson(Lists instance) => <String, dynamic>{
      'ints': instance.ints,
      'maybeInts': instance.maybeInts,
      'strings': instance.strings,
      'doubles': instance.doubles,
      'dynamics': instance.dynamics,
      'objects': instance.objects,
      'nullables': instance.nullables,
      'rawList': instance.rawList,
      'names': instance.names.toList(),
      'maybeSet': instance.maybeSet?.toList(),
      'iterable': instance.iterable.toList(),
      'dates': instance.dates.map((e) => e?.toIso8601String()).toList(),
      'durations': instance.durations.map((e) => e.inMicroseconds).toList(),
      'items': instance.items,
      'maybeItems': instance.maybeItems,
      'colors': instance.colors
          .map((e) => e.map((e) => _$ColorEnumMap[e]!).toList())
          .toList(),
      'bigs': instance.bigs?.map((e) => e.toString()).toList(),
      'uris': instance.uris.map((e) => e.toString()).toList(),
    };

const _$ColorEnumMap = {
  Color.red: 'red',
  Color.green: 'green',
  Color.deepBlue: 'deepBlue',
};

Map<String, dynamic> _$OnlyToJsonToJson(OnlyToJson instance) =>
    <String, dynamic>{
      'list': instance.list,
      'map': instance.map
          ?.map((k, e) => MapEntry(k.toIso8601String(), _$ColorEnumMap[e]!)),
      'lists': instance.lists,
      'queue': instance.queue?.toList(),
    };

Maps _$MapsFromJson(Map<String, dynamic> json) => Maps(
      json['plain'] as Map<String, dynamic>,
      json['dynamicKeys'] as Map<String, dynamic>,
      json['object'] as Map<String, dynamic>,
      json['maybeObject'] as Map<String, dynamic>?,
      (json['objects'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, e as Object),
      ),
      Map<String, int>.from(json['counts'] as Map),
      (json['maybeCounts'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as int),
      ),
      (json['ratios'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      Map<String, String?>.from(json['words'] as Map),
      (json['items'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, Item.fromJson(e as Map<String, dynamic>)),
      ),
      (json['byColor'] as Map<String, dynamic>).map(
        (k, e) => MapEntry($enumDecode(_$ColorEnumMap, k), e as int),
      ),
      (json['byInt'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(int.parse(k), e as String?),
      ),
      (json['byDate'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(DateTime.parse(k), DateTime.parse(e as String)),
      ),
      (json['byBig'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            BigInt.parse(k), e == null ? null : Uri.parse(e as String)),
      ),
      (json['byUri'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(Uri.parse(k), Duration(microseconds: e as int)),
      ),
      (json['nested'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
            k,
            (e as List<dynamic>)
                .map((e) => (e as Map<String, dynamic>).map(
                      (k, e) => MapEntry(
                          k,
                          e == null
                              ? null
                              : Item.fromJson(e as Map<String, dynamic>)),
                    ))
                .toList()),
      ),
    );

Map<String, dynamic> _$MapsToJson(Maps instance) => <String, dynamic>{
      'plain': instance.plain,
      'dynamicKeys': instance.dynamicKeys,
      'object': instance.object,
      'maybeObject': instance.maybeObject,
      'objects': instance.objects,
      'counts': instance.counts,
      'maybeCounts': instance.maybeCounts,
      'ratios': instance.ratios,
      'words': instance.words,
      'items': instance.items,
      'byColor':
          instance.byColor.map((k, e) => MapEntry(_$ColorEnumMap[k]!, e)),
      'byInt': instance.byInt?.map((k, e) => MapEntry(k.toString(), e)),
      'byDate': instance.byDate
          .map((k, e) => MapEntry(k.toIso8601String(), e.toIso8601String())),
      'byBig':
          instance.byBig.map((k, e) => MapEntry(k.toString(), e?.toString())),
      'byUri': instance.byUri
          .map((k, e) => MapEntry(k.toString(), e.inMicroseconds)),
      'nested': instance.nested,
    };

AnyMaps _$AnyMapsFromJson(Map json) => AnyMaps(
      json['plain'] as Map,
      json['dynamicKeys'] as Map?,
      Map<String, dynamic>.from(json['object'] as Map),
      Map<String, dynamic>.from(json['objectKeys'] as Map),
      Map<String, int>.from(json['objectCounts'] as Map),
      Map<String, int>.from(json['counts'] as Map),
      (json['items'] as Map).map(
        (k, e) => MapEntry(
            k as String, Item.fromJson(Map<String, dynamic>.from(e as Map))),
      ),
      (json['byInt'] as Map).map(
        (k, e) => MapEntry(
            int.parse(k as String),
            e == null
                ? null
                : Item.fromJson(Map<String, dynamic>.from(e as Map))),
      ),
      (json['byColor'] as Map).map(
        (k, e) => MapEntry($enumDecode(_$ColorEnumMap, k),
            $enumDecodeNullable(_$ColorEnumMap, e)),
      ),
      json['item'] == null
          ? null
          : Item.fromJson(Map<String, dynamic>.from(json['item'] as Map)),
      (json['list'] as List<dynamic>)
          .map((e) => Item.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );

Map<String, dynamic> _$AnyMapsToJson(AnyMaps instance) => <String, dynamic>{
      'plain': instance.plain,
      'dynamicKeys': instance.dynamicKeys,
      'object': instance.object,
      'objectKeys': instance.objectKeys,
      'objectCounts': instance.objectCounts,
      'counts': instance.counts,
      'items': instance.items.map((k, e) => MapEntry(k, e.toJson())),
      'byInt':
          instance.byInt.map((k, e) => MapEntry(k.toString(), e?.toJson())),
      'byColor': instance.byColor
          .map((k, e) => MapEntry(_$ColorEnumMap[k]!, _$ColorEnumMap[e])),
      'item': instance.item?.toJson(),
      'list': instance.list.map((e) => e.toJson()).toList(),
    };
