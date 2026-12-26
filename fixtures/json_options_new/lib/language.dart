// @dart=3.8
import 'package:json_annotation/json_annotation.dart';

part 'language.g.dart';

@JsonSerializable()
class Language {
  Language.make(this.firstDate, {required this.nested, this.dates = const []});

  /// When.
  final DateTime firstDate;
  final Nested nested;
  final List<DateTime?> dates;
}

@JsonSerializable(createJsonSchema: false)
class Nested {
  Nested.make({this.longName});
  final String? longName;
}
