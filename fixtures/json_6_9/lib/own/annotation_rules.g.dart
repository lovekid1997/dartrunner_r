// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'annotation_rules.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rules _$RulesFromJson(Map<String, dynamic> json) => Rules(
      $enumDecode(_$MarkedEnumMap, json['marked']),
      $enumDecode(_$WithGetterEnumMap, json['getter']),
      Box<int>.fromJson(json['box'] as Map<String, dynamic>,
          (value) => (value as num).toInt()),
    );

Map<String, dynamic> _$RulesToJson(Rules instance) => <String, dynamic>{
      'marked': _$MarkedEnumMap[instance.marked]!,
      'getter': _$WithGetterEnumMap[instance.getter],
      'box': instance.box.toJson(
        (value) => value,
      ),
    };

const _$MarkedEnumMap = {
  Marked.subclass: 'subclass',
  Marked.exact: 'y',
};

const _$WithGetterEnumMap = {
  WithGetter.first: null,
  WithGetter.second: null,
};

NamedNew _$NamedNewFromJson(Map<String, dynamic> json) => NamedNew.new(
      (json['a'] as num).toInt(),
    );

Map<String, dynamic> _$NamedNewToJson(NamedNew instance) => <String, dynamic>{
      'a': instance.a,
    };

// **************************************************************************
// JsonLiteralGenerator
// **************************************************************************

final _$FirstJsonLiteral = {
  'a': [1, 'x']
};

final _$thirdJsonLiteral = {
  'a': [1, 'x']
};

final _$secondJsonLiteral = {
  'a': [1, 'x']
};

final _$fourthJsonLiteral = {
  'a': [1, 'x']
};

final _$FifthJsonLiteral = {
  'a': [1, 'x']
};
