import 'package:json_annotation/json_annotation.dart';

part 'literal.g.dart';

@JsonLiteral('literal.json')
Map get data => _$dataJsonLiteral;

@JsonLiteral('literal.json', asConst: true)
Map get constData => _$constDataJsonLiteral;
