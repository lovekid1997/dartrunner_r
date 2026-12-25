import 'package:json_annotation/json_annotation.dart';

part 'converters.g.dart';

class Money {
  final int cents;
  Money(this.cents);
}

class MoneyConverter implements JsonConverter<Money, int> {
  const MoneyConverter();
  @override
  Money fromJson(int json) => Money(json);
  @override
  int toJson(Money object) => object.cents;
}

class Stamp {}

class StampConverter extends JsonConverter<Stamp, String?> {
  const StampConverter.named();
  @override
  Stamp fromJson(String? json) => Stamp();
  @override
  String? toJson(Stamp object) => null;
}

class Bag {}

class BagConverter implements JsonConverter<Bag?, Map<String, dynamic>> {
  const BagConverter();
  @override
  Bag? fromJson(Map<String, dynamic> json) => null;
  @override
  Map<String, dynamic> toJson(Bag? object) => {};
}

class AnyConverter<T> implements JsonConverter<T, Object?> {
  const AnyConverter();
  @override
  T fromJson(Object? json) => json as T;
  @override
  Object? toJson(T object) => object;
}

class DayConverter implements JsonConverter<DateTime, int> {
  const DayConverter();
  @override
  DateTime fromJson(int json) => DateTime.now();
  @override
  int toJson(DateTime object) => 0;
}

const dayConverter = DayConverter();

class Holder {
  static const converter = IdConverter();
}

class Id {}

class IdConverter implements JsonConverter<Id, List<dynamic>> {
  const IdConverter();
  @override
  Id fromJson(List<dynamic> json) => Id();
  @override
  List<dynamic> toJson(Id object) => [];
}

@JsonSerializable()
@MoneyConverter()
class Wallet {
  final Money balance;
  final Money? debt;
  final List<Money> history;
  final Map<String, Money?>? byName;
  @StampConverter.named()
  final Stamp stamp;
  @StampConverter.named()
  final Stamp? maybeStamp;
  @BagConverter()
  final Bag? bag;
  @dayConverter
  final DateTime day;
  @dayConverter
  final DateTime? maybeDay;
  @Holder.converter
  final Id id;

  Wallet(this.balance, this.debt, this.history, this.byName, this.stamp,
      this.maybeStamp, this.bag, this.day, this.maybeDay, this.id);

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);
  Map<String, dynamic> toJson() => _$WalletToJson(this);
}

@JsonSerializable(converters: [MoneyConverter(), DayConverter()])
class Listed {
  final Money balance;
  final DateTime? day;

  @JsonKey(includeIfNull: false)
  final Money? optional;

  @JsonKey(includeIfNull: false)
  @StampConverter.named()
  final Stamp? stamp;

  Listed(this.balance, this.day, this.optional, this.stamp);

  factory Listed.fromJson(Map<String, dynamic> json) => _$ListedFromJson(json);
  Map<String, dynamic> toJson() => _$ListedToJson(this);
}

@JsonSerializable()
class Generic<T> {
  @AnyConverter()
  final T value;
  @AnyConverter()
  final T? maybe;

  Generic(this.value, this.maybe);

  factory Generic.fromJson(Map<String, dynamic> json) =>
      _$GenericFromJson(json);
  Map<String, dynamic> toJson() => _$GenericToJson(this);
}

int _toInt(DateTime? value) => 0;
DateTime? _fromInt(int? value) => null;
int? _maybeInt(Object? value) => null;
List<String> _split(String value) => [];
String _join(List<String> value) => '';
T _identity<T>(Object? value) => value as T;
Object? _erase<T>(T value) => value;
int _count(Map? value, [int extra = 0]) => 0;
Map _uncount(int value) => {};
Money _money(dynamic value) => Money(0);
int _cents(Money value) => 0;

class Functions2 {
  static double parse(List<dynamic> value) => 0;
  static List<dynamic> write(double value) => [];
  Functions2();
  Functions2.from(double value);
}

double _fromMap(Map<String, dynamic> value) => 0;
int _fromObject(Object value) => 0;
int _fromDouble(double value) => 0;
int _fromMaybe(int? value) => 0;

@JsonSerializable()
class Functions {
  @JsonKey(fromJson: _fromInt, toJson: _toInt)
  final DateTime? at;
  @JsonKey(toJson: _maybeInt, includeIfNull: false)
  final DateTime? written;
  @JsonKey(fromJson: _split, toJson: _join)
  final List<String> words;
  @JsonKey(fromJson: _identity, toJson: _erase)
  final int generic;
  @JsonKey(fromJson: _uncount, toJson: _count)
  final Map? counted;
  @JsonKey(fromJson: _money, toJson: _cents)
  final Money money;
  @JsonKey(fromJson: Functions2.parse, toJson: Functions2.write)
  final double parsed;
  @JsonKey(fromJson: _fromMap)
  final double fromMap;
  @JsonKey(fromJson: _fromObject)
  final int fromObject;
  @JsonKey(fromJson: _fromDouble, defaultValue: 2)
  final int fromDouble;
  @JsonKey(fromJson: _fromMaybe)
  final int fromMaybe;
  @JsonKey(fromJson: _split, defaultValue: ['a'])
  final List<String> preset;

  Functions(
      this.at,
      this.written,
      this.words,
      this.generic,
      this.counted,
      this.money,
      this.parsed,
      this.fromMap,
      this.fromObject,
      this.fromDouble,
      this.fromMaybe,
      this.preset);

  factory Functions.fromJson(Map<String, dynamic> json) =>
      _$FunctionsFromJson(json);
  Map<String, dynamic> toJson() => _$FunctionsToJson(this);
}
