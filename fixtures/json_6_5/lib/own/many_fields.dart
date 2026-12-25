import 'package:json_annotation/json_annotation.dart';

import 'far_mix.dart';
import 'near_base.dart';

part 'many_fields.g.dart';

/// More than 32 fields: `List.sort` is not an insertion sort then.
@JsonSerializable()
class Many extends Base1 with Mix {
  int? z0;
  int? z1;
  int? z2;
  int? z3;
  int? z4;
  int? z5;
}
