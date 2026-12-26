// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'converters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Converted _$ConvertedFromJson(Map<String, dynamic> json) =>
    Converted(
        _$JsonConverterFromJson<double, Meters>(
          (json['distance'] as num?)?.toDouble(),
          const MetersConverter().fromJson,
        ),
        _$JsonConverterFromJson<String, Id>(
          json['id'],
          const IdConverter().fromJson,
        ),
      )
      ..byDay = (json['byDay'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          const DayConverter().fromJson(k),
          const IdConverter().fromJson(e as String),
        ),
      )
      ..meters = (json['meters'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          const DayConverter().fromJson(k),
          const MetersConverter().fromJson((e as num).toDouble()),
        ),
      )
      ..number = const NumberText().fromJson(json['number'] as String)
      ..maybe = const MaybeNumberText().fromJson(json['maybe'] as String?);

Map<String, dynamic> _$ConvertedToJson(Converted instance) => <String, dynamic>{
  'distance': ?_$JsonConverterToJson<double, Meters>(
    instance.distance,
    const MetersConverter().toJson,
  ),
  'id': ?_$JsonConverterToJson<String, Id>(
    instance.id,
    const IdConverter().toJson,
  ),
  'byDay': instance.byDay.map(
    (k, e) =>
        MapEntry(const DayConverter().toJson(k), const IdConverter().toJson(e)),
  ),
  'meters': ?instance.meters?.map(
    (k, e) => MapEntry(
      const DayConverter().toJson(k),
      const MetersConverter().toJson(e),
    ),
  ),
  'number': const NumberText().toJson(instance.number),
  'maybe': ?const MaybeNumberText().toJson(instance.maybe),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

AnyDays _$AnyDaysFromJson(Map json) => AnyDays()
  ..byDay = (json['byDay'] as Map).map(
    (k, e) => MapEntry(
      const DayConverter().fromJson(k as String),
      (e as num).toInt(),
    ),
  )
  ..numbers = (json['numbers'] as Map).map(
    (k, e) => MapEntry(
      const NumberText().fromJson(k as String),
      const NumberText().fromJson(e as String),
    ),
  );

Map<String, dynamic> _$AnyDaysToJson(AnyDays instance) => <String, dynamic>{
  'byDay': instance.byDay.map(
    (k, e) => MapEntry(const DayConverter().toJson(k), e),
  ),
  'numbers': instance.numbers.map(
    (k, e) =>
        MapEntry(const NumberText().toJson(k), const NumberText().toJson(e)),
  ),
};

Explicit _$ExplicitFromJson(Map<String, dynamic> json) =>
    Explicit(const Boxed<int>().fromJson(json['value']))
      ..names = _$JsonConverterFromJson<Object, List<String>>(
        json['names'],
        const ListBoxed<String>().fromJson,
      );

Map<String, dynamic> _$ExplicitToJson(Explicit instance) => <String, dynamic>{
  'value': const Boxed<int>().toJson(instance.value),
  'names': _$JsonConverterToJson<Object, List<String>>(
    instance.names,
    const ListBoxed<String>().toJson,
  ),
};

Generic<T, U> _$GenericFromJson<T, U extends Object>(
  Map<String, dynamic> json,
) => Generic<T, U>(
  Boxed<T>().fromJson(json['value']),
  ListBoxed<T>().fromJson(json['items'] as Object),
  Boxed<T?>().fromJson(json['maybe']),
  _$JsonConverterFromJson<Object, U>(json['strict'], Strict<U>().fromJson),
);

Map<String, dynamic> _$GenericToJson<T, U extends Object>(
  Generic<T, U> instance,
) => <String, dynamic>{
  'value': Boxed<T>().toJson(instance.value),
  'items': ListBoxed<T>().toJson(instance.items),
  'maybe': _$JsonConverterToJson<Object?, T>(
    instance.maybe,
    Boxed<T?>().toJson,
  ),
  'strict': _$JsonConverterToJson<Object, U>(
    instance.strict,
    Strict<U>().toJson,
  ),
};
