// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keys.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Keys _$KeysFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['needed', 'strict'],
    disallowNullValues: const ['strict', 'alsoStrict'],
  );
  return Keys(
    json['full name'] as String,
    json[r'$id'] as int,
    json["it's"] as String?,
    json['title'] as String? ?? 'nobody',
    (json['ratio'] as num?)?.toDouble() ?? 1,
    (json['tiny'] as num?)?.toDouble() ?? -2.5e-9,
    (json['huge'] as num?)?.toDouble() ?? 1e+30,
    json['lucky'] as int? ?? _seven(),
    (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
        ['a', 'b\n'],
    (json['map'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, e as int),
        ) ??
        {'a': 1, 'b': 2},
    (json['set'] as List<dynamic>?)?.map((e) => e as int).toSet() ?? {1},
    json['yes'] as bool? ?? true,
    json['needed'] as String,
    json['strict'] as String?,
    json['alsoStrict'] as int?,
    json['hidden'] as String?,
    _read(json, 'read') as String?,
    Reader.read(json, 'number') as int? ?? 3,
    json['pause'] == null ? 5 : Duration(microseconds: json['pause'] as int),
    json['object'] as Object? ?? 'x',
  );
}

Map<String, dynamic> _$KeysToJson(Keys instance) {
  final val = <String, dynamic>{
    'full name': instance.name,
    r'$id': instance.id,
    "it's": instance.quoted,
    'title': instance.title,
    'ratio': instance.ratio,
    'tiny': instance.tiny,
    'huge': instance.huge,
    'lucky': instance.lucky,
    'tags': instance.tags,
    'map': instance.map,
    'set': instance.set.toList(),
    'yes': instance.yes,
    'needed': instance.needed,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('strict', instance.strict);
  writeNotNull('alsoStrict', instance.alsoStrict);
  writeNotNull('hidden', instance.hidden);
  val['read'] = instance.read;
  val['number'] = instance.number;
  val['pause'] = instance.pause.inMicroseconds;
  val['object'] = instance.object;
  return val;
}

CtorDefaults _$CtorDefaultsFromJson(Map<String, dynamic> json) => CtorDefaults(
      a: json['a'] as int? ?? 1,
      b: json['b'] as String? ?? 'two',
      c: (json['c'] as List<dynamic>?)?.map((e) => e as int).toList() ??
          const [3],
      d: (json['d'] as num?)?.toDouble() ?? 4,
      e: json['e'] == null ? null : Duration(microseconds: json['e'] as int),
      f: json['f'] as int? ?? 2,
    );

Map<String, dynamic> _$CtorDefaultsToJson(CtorDefaults instance) =>
    <String, dynamic>{
      'a': instance.a,
      'b': instance.b,
      'c': instance.c,
      'd': instance.d,
      'e': instance.e?.inMicroseconds,
      'f': instance.f,
    };
