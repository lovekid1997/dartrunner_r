import 'package:json_annotation/json_annotation.dart';

part 'odd_literals.g.dart';

@JsonLiteral('odd_mark.json')
Object get mark => _$markJsonLiteral;

@JsonLiteral('odd_numbers.json')
Object get numbers => _$numbersJsonLiteral;
