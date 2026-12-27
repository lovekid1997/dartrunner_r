// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aliases.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Aliases _$AliasesFromJson(Map<String, dynamic> json) => Aliases()
  ..numbers = (json['numbers'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList()
  ..maybeNumbers = (json['maybeNumbers'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList()
  ..text = json['text'] as Text
  ..pair = _$recordConvertNullable(
    json['pair'],
    ($jsonValue) => (
      ($jsonValue[r'$1'] as num).toInt(),
      ($jsonValue[r'$2'] as num).toInt(),
    ),
  )
  ..id = (json['id'] as num).toInt()
  ..maybeId = (json['maybeId'] as num?)?.toInt()
  ..json = json['json'] as Map<String, dynamic>
  ..maybeJson = json['maybeJson'] as Map<String, dynamic>?
  ..amounts = (json['amounts'] as List<dynamic>)
      .map((e) => e as Amount)
      .toList()
  ..byName = Map<String, Amount>.from(json['byName'] as Map)
  ..hidden = (json['hidden'] as num).toInt();

// ignore: unused_element
abstract class _$AliasesPerFieldToJson {
  // ignore: unused_element
  static Object? numbers(Numbers instance) => instance;
  // ignore: unused_element
  static Object? maybeNumbers(Numbers? instance) => instance;
  // ignore: unused_element
  static Object? text(Text instance) => instance;
  // ignore: unused_element
  static Object? pair(Pair<int>? instance) => instance == null
      ? null
      : <String, dynamic>{r'$1': instance.$1, r'$2': instance.$2};
  // ignore: unused_element
  static Object? id(int instance) => instance;
  // ignore: unused_element
  static Object? maybeId(int? instance) => instance;
  // ignore: unused_element
  static Object? json(Json instance) => instance;
  // ignore: unused_element
  static Object? maybeJson(Json? instance) => instance;
  // ignore: unused_element
  static Object? amounts(List<Amount> instance) => instance;
  // ignore: unused_element
  static Object? byName(Map<String, Amount> instance) => instance;
  // ignore: unused_element
  static Object? hidden(Hidden instance) => instance;
}

Map<String, dynamic> _$AliasesToJson(Aliases instance) => <String, dynamic>{
  'numbers': instance.numbers,
  'maybeNumbers': instance.maybeNumbers,
  'text': instance.text,
  'pair': instance.pair == null
      ? null
      : <String, dynamic>{r'$1': instance.pair!.$1, r'$2': instance.pair!.$2},
  'id': instance.id,
  'maybeId': instance.maybeId,
  'json': instance.json,
  'maybeJson': instance.maybeJson,
  'amounts': instance.amounts,
  'byName': instance.byName,
  'hidden': instance.hidden,
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);
