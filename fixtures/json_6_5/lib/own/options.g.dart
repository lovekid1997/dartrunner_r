// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Snake _$SnakeFromJson(Map<String, dynamic> json) => Snake(
      json['one_two'] as int,
      json['a_b_c'] as int?,
    );

Map<String, dynamic> _$SnakeToJson(Snake instance) => <String, dynamic>{
      'one_two': instance.oneTwo,
      'a_b_c': instance.ABC,
    };

Kebab _$KebabFromJson(Map<String, dynamic> json) => Kebab(
      json['one-two'] as int,
    );

const _$KebabFieldMap = <String, String>{
  'oneTwo': 'one-two',
};

Map<String, dynamic> _$KebabToJson(Kebab instance) => <String, dynamic>{
      'one-two': instance.oneTwo,
    };

Pascal _$PascalFromJson(Map<String, dynamic> json) => Pascal(
      json['OneTwo'] as int,
    );

Map<String, dynamic> _$PascalToJson(Pascal instance) => <String, dynamic>{
      'OneTwo': instance.oneTwo,
    };

Map<String, dynamic> _$ScreamingToJson(Screaming instance) => <String, dynamic>{
      'ONE_TWO': instance.oneTwo,
    };

NoToJson _$NoToJsonFromJson(Map<String, dynamic> json) => NoToJson(
      json['a'] as int,
    );

Sparse _$SparseFromJson(Map<String, dynamic> json) => Sparse(
      json['a'] as int,
      json['b'] as int?,
      json['c'] as int,
      json['d'] == null ? null : DateTime.parse(json['d'] as String),
      json['e'],
      json['f'] as int?,
      json['g'] as int,
    );

Map<String, dynamic> _$SparseToJson(Sparse instance) {
  final val = <String, dynamic>{
    'a': instance.a,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('b', instance.b);
  val['c'] = instance.c;
  writeNotNull('d', instance.d?.toIso8601String());
  writeNotNull('e', instance.e);
  writeNotNull('f', instance.f);
  val['g'] = instance.g;
  return val;
}

Closed _$ClosedFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['a', 'bee'],
    requiredKeys: const ['a'],
  );
  return Closed(
    json['a'] as int,
    json['bee'] as int,
  );
}

Map<String, dynamic> _$ClosedToJson(Closed instance) => <String, dynamic>{
      'a': instance.a,
      'bee': instance.b,
    };

Named _$NamedFromJson(Map<String, dynamic> json) => Named.named(
      json['b'] as int,
    );

Picky _$PickyFromJson(Map<String, dynamic> json) => Picky(
      a: json['a'] as int?,
    )..c = json['c'] as int?;

Map<String, dynamic> _$PickyToJson(Picky instance) => <String, dynamic>{
      'a': instance.a,
      'c': instance.c,
    };

Checked _$CheckedFromJson(Map<String, dynamic> json) => $checkedCreate(
      'Checked',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['b_key'],
        );
        final val = Checked(
          $checkedConvert('a', (v) => v as int),
          $checkedConvert('b_key', (v) => v as String?),
          $checkedConvert('c', (v) => v as int? ?? 3),
          f: $checkedConvert(
            'f',
            (v) => v as int?,
            readValue: _read,
          ),
        );
        $checkedConvert('d', (v) => val.d = v as int?);
        $checkedConvert(
          'e',
          (v) => val.e = v as int?,
          readValue: _read,
        );
        $checkedConvert(
            'g',
            (v) => val.g = (v as List<dynamic>?)
                ?.map((e) => Checked.fromJson(e as Map<String, dynamic>))
                .toList());
        return val;
      },
      fieldKeyMap: const {'b': 'b_key'},
    );

Map<String, dynamic> _$CheckedToJson(Checked instance) => <String, dynamic>{
      'a': instance.a,
      'b_key': instance.b,
      'c': instance.c,
      'd': instance.d,
      'e': instance.e,
      'f': instance.f,
      'g': instance.g,
    };

CheckedAny _$CheckedAnyFromJson(Map json) => $checkedCreate(
      'CheckedAny',
      json,
      ($checkedConvert) {
        final val = CheckedAny(
          $checkedConvert('a', (v) => v as int),
        );
        return val;
      },
    );

Map<String, dynamic> _$CheckedAnyToJson(CheckedAny instance) =>
    <String, dynamic>{
      'a': instance.a,
    };
