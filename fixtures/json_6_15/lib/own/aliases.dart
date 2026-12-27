import 'package:json_annotation/json_annotation.dart';

import 'alias_types.dart';
import 'alias_types.dart' as prefixed show Hidden;

part 'aliases.g.dart';

typedef Numbers = List<int>;
typedef Text = String?;
typedef Pair<T> = (T, T);
typedef Id<T> = T;

@JsonSerializable(createPerFieldToJson: true)
class Aliases {
  Aliases();

  Numbers numbers = [];
  Numbers? maybeNumbers;
  Text text;
  Pair<int>? pair;
  Id<int> id = 0;
  Id<int?> maybeId;
  Json json = {};
  Json? maybeJson;
  List<Amount> amounts = [];
  Map<String, Amount> byName = {};
  prefixed.Hidden hidden = 0;
}
