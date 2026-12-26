// A `hide` leaves a name to the next import.

import 'package:riverpod/riverpod.dart' as hidden hide Ref;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shown.g.dart';

@riverpod
int shown(Ref ref) => 1;
