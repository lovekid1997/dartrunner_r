import 'package:json_annotation/json_annotation.dart';

part 'catalog.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum Genre { novel, shortStory, @JsonValue('how-to') howTo }

class CentsConverter implements JsonConverter<double, int> {
  const CentsConverter();

  @override
  double fromJson(int json) => json / 100;

  @override
  int toJson(double object) => (object * 100).round();
}

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class Entry {
  Entry({
    required this.title,
    required this.genre,
    required this.price,
    this.publishedOn,
    this.pageCount = 0,
    this.internalNote,
    this.related = const [],
  });

  factory Entry.fromJson(Map<String, dynamic> json) => _$EntryFromJson(json);

  @JsonKey(name: 'name', required: true)
  final String title;
  @JsonKey(unknownEnumValue: Genre.novel)
  final Genre genre;
  @CentsConverter()
  final double price;
  final DateTime? publishedOn;
  @JsonKey(defaultValue: 0)
  final int pageCount;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? internalNote;
  final List<Entry> related;

  Map<String, dynamic> toJson() => _$EntryToJson(this);
}

@JsonSerializable(genericArgumentFactories: true, checked: true)
class Envelope<T> {
  Envelope(this.data, this.total);

  factory Envelope.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$EnvelopeFromJson(json, fromJsonT);

  final T data;
  final BigInt total;

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$EnvelopeToJson(this, toJsonT);
}
