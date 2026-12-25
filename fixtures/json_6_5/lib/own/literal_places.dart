// The original writes a literal for an annotation on any declaration.
import 'package:json_annotation/json_annotation.dart';

part 'literal_places.g.dart';

@JsonLiteral('literal_places.json')
typedef Alias = List<int>;

@JsonLiteral('literal_places.json')
final variable = _$variableJsonLiteral;

@JsonLiteral('literal_places.json')
mixin Mixed {}

@JsonLiteral('literal_places.json')
void function() {}

@JsonLiteral('literal_places.json')
extension Extended on int {}

@JsonLiteral('literal_places.json')
enum Kind { a }

@JsonLiteral('literal_places.json', asConst: true)
class Holder {}

@JsonLiteral('literal_places.json')
Object get getter => _$getterJsonLiteral;
