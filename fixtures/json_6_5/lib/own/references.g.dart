// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'references.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bare _$BareFromJson(Map<String, dynamic> json) => Bare(
      json['id'] as int,
    );

Map<String, dynamic> _$BareToJson(Bare instance) => <String, dynamic>{
      'id': instance.id,
    };

UsesBare _$UsesBareFromJson(Map<String, dynamic> json) => UsesBare(
      Bare.fromJson(json['one'] as Map<String, dynamic>),
      json['other'] == null
          ? null
          : Bare.fromJson(json['other'] as Map<String, dynamic>),
      (json['many'] as List<dynamic>)
          .map((e) => Bare.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UsesBareToJson(UsesBare instance) => <String, dynamic>{
      'one': instance.one.toJson(),
      'other': instance.other?.toJson(),
      'many': instance.many.map((e) => e.toJson()).toList(),
    };

UsesBareAnyMap _$UsesBareAnyMapFromJson(Map json) => UsesBareAnyMap(
      json['one'] == null ? null : Bare.fromJson(json['one'] as Map),
    );

Map<String, dynamic> _$UsesBareAnyMapToJson(UsesBareAnyMap instance) =>
    <String, dynamic>{
      'one': instance.one?.toJson(),
    };

Raw _$RawFromJson(Map<String, dynamic> json) => Raw(
      _length(json['length'] as Map),
      _count(json['count'] as List),
    )..score = const ScoreConverter().fromJson(json['score'] as int);

Map<String, dynamic> _$RawToJson(Raw instance) => <String, dynamic>{
      'length': instance.length,
      'count': instance.count,
      'score': const ScoreConverter().toJson(instance.score),
    };

Derived _$DerivedFromJson(Map<String, dynamic> json) => Derived(
      label: json['base_label'] as String? ?? 'none',
      size: json['size'] as int? ?? 3,
    );

Map<String, dynamic> _$DerivedToJson(Derived instance) => <String, dynamic>{
      'size': instance.size,
      'base_label': instance.label,
    };

Looses _$LoosesFromJson(Map<String, dynamic> json) => Looses(
      (json['many'] as List<dynamic>)
          .map((e) => Loose.fromJson(e as Object))
          .toList(),
      (json['named'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, Loose.fromJson(e as Object)),
      ),
      (json['untyped'] as List<dynamic>)
          .map((e) => Untyped.fromJson(e))
          .toList(),
    );

Map<String, dynamic> _$LoosesToJson(Looses instance) => <String, dynamic>{
      'many': instance.many,
      'named': instance.named,
      'untyped': instance.untyped,
    };
