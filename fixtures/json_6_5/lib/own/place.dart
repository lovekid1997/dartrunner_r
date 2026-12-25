import 'package:json_annotation/json_annotation.dart';

import 'place_base.dart';
import 'place_mix.dart';

part 'place.g.dart';

@JsonSerializable()
class Place extends Small with Late {}
