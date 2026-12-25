// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'converters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Wallet _$WalletFromJson(Map<String, dynamic> json) => Wallet(
      const MoneyConverter().fromJson(json['balance'] as int),
      _$JsonConverterFromJson<int, Money>(
          json['debt'], const MoneyConverter().fromJson),
      (json['history'] as List<dynamic>)
          .map((e) => const MoneyConverter().fromJson(e as int))
          .toList(),
      (json['byName'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
            k,
            _$JsonConverterFromJson<int, Money>(
                e, const MoneyConverter().fromJson)),
      ),
      const StampConverter.named().fromJson(json['stamp'] as String?),
      const StampConverter.named().fromJson(json['maybeStamp'] as String?),
      _$JsonConverterFromJson<Map<String, dynamic>, Bag?>(
          json['bag'], const BagConverter().fromJson),
      dayConverter.fromJson(json['day'] as int),
      _$JsonConverterFromJson<int, DateTime>(
          json['maybeDay'], dayConverter.fromJson),
      Holder.converter.fromJson(json['id'] as List),
    );

Map<String, dynamic> _$WalletToJson(Wallet instance) => <String, dynamic>{
      'balance': const MoneyConverter().toJson(instance.balance),
      'debt': _$JsonConverterToJson<int, Money>(
          instance.debt, const MoneyConverter().toJson),
      'history': instance.history.map(const MoneyConverter().toJson).toList(),
      'byName': instance.byName?.map((k, e) => MapEntry(k,
          _$JsonConverterToJson<int, Money>(e, const MoneyConverter().toJson))),
      'stamp': const StampConverter.named().toJson(instance.stamp),
      'maybeStamp': _$JsonConverterToJson<String?, Stamp>(
          instance.maybeStamp, const StampConverter.named().toJson),
      'bag': const BagConverter().toJson(instance.bag),
      'day': dayConverter.toJson(instance.day),
      'maybeDay': _$JsonConverterToJson<int, DateTime>(
          instance.maybeDay, dayConverter.toJson),
      'id': Holder.converter.toJson(instance.id),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);

Listed _$ListedFromJson(Map<String, dynamic> json) => Listed(
      const MoneyConverter().fromJson(json['balance'] as int),
      _$JsonConverterFromJson<int, DateTime>(
          json['day'], const DayConverter().fromJson),
      _$JsonConverterFromJson<int, Money>(
          json['optional'], const MoneyConverter().fromJson),
      const StampConverter.named().fromJson(json['stamp'] as String?),
    );

Map<String, dynamic> _$ListedToJson(Listed instance) {
  final val = <String, dynamic>{
    'balance': const MoneyConverter().toJson(instance.balance),
    'day': _$JsonConverterToJson<int, DateTime>(
        instance.day, const DayConverter().toJson),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull(
      'optional',
      _$JsonConverterToJson<int, Money>(
          instance.optional, const MoneyConverter().toJson));
  writeNotNull(
      'stamp',
      _$JsonConverterToJson<String?, Stamp>(
          instance.stamp, const StampConverter.named().toJson));
  return val;
}

Generic<T> _$GenericFromJson<T>(Map<String, dynamic> json) => Generic<T>(
      AnyConverter<T>().fromJson(json['value']),
      AnyConverter<T?>().fromJson(json['maybe']),
    );

Map<String, dynamic> _$GenericToJson<T>(Generic<T> instance) =>
    <String, dynamic>{
      'value': AnyConverter<T>().toJson(instance.value),
      'maybe': _$JsonConverterToJson<Object?, T>(
          instance.maybe, AnyConverter<T?>().toJson),
    };

Functions _$FunctionsFromJson(Map<String, dynamic> json) => Functions(
      _fromInt(json['at'] as int?),
      json['written'] == null
          ? null
          : DateTime.parse(json['written'] as String),
      _split(json['words'] as String),
      _identity(json['generic']),
      _uncount(json['counted'] as int),
      _money(json['money']),
      Functions2.parse(json['parsed'] as List),
      _fromMap(json['fromMap'] as Map<String, dynamic>),
      _fromObject(json['fromObject'] as Object),
      json['fromDouble'] == null
          ? 2
          : _fromDouble(json['fromDouble'] as double),
      _fromMaybe(json['fromMaybe'] as int?),
      json['preset'] == null ? ['a'] : _split(json['preset'] as String),
    );

Map<String, dynamic> _$FunctionsToJson(Functions instance) {
  final val = <String, dynamic>{
    'at': _toInt(instance.at),
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('written', _maybeInt(instance.written));
  val['words'] = _join(instance.words);
  val['generic'] = _erase(instance.generic);
  val['counted'] = _count(instance.counted);
  val['money'] = _cents(instance.money);
  val['parsed'] = Functions2.write(instance.parsed);
  val['fromMap'] = instance.fromMap;
  val['fromObject'] = instance.fromObject;
  val['fromDouble'] = instance.fromDouble;
  val['fromMaybe'] = instance.fromMaybe;
  val['preset'] = instance.preset;
  return val;
}
