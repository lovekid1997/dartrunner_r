import 'package:json_annotation/json_annotation.dart';

part 'record_types.g.dart';

typedef Pair = (int, String?);

class PairConverter extends JsonConverter<Pair, List<Object?>> {
  const PairConverter();
  @override
  Pair fromJson(List<Object?> json) => (json.first! as int, null);
  @override
  List<Object?> toJson(Pair object) => [object.$1, object.$2];
}

class NamedConverter extends JsonConverter<({int a, List<String> b}), Map<String, dynamic>> {
  const NamedConverter();
  @override
  ({int a, List<String> b}) fromJson(Map<String, dynamic> json) => (a: 1, b: []);
  @override
  Map<String, dynamic> toJson(({int a, List<String> b}) object) => {};
}

class SingleConverter extends JsonConverter<(int,), String> {
  const SingleConverter();
  @override
  (int,) fromJson(String json) => (1,);
  @override
  String toJson((int,) object) => '';
}

@JsonSerializable()
@PairConverter()
@NamedConverter()
@SingleConverter()
class Records {
  Records(this.pair, this.named, this.single);
  final Pair? pair;
  final ({int a, List<String> b})? named;
  final (int,)? single;
}
