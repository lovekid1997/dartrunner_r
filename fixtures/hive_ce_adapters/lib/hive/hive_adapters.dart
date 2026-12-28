import 'package:hive_ce/hive_ce.dart';

import '../models/frozen.dart';
import '../models/generic.dart' as g;
import '../models/person.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<Added>(),
  AdapterSpec<Person>(),
  AdapterSpec<Frozen>(),
  AdapterSpec<Status>(),
  AdapterSpec<Empty>(),
  AdapterSpec<Local>(),
  // Until 1.12.0, a generic type moves behind the others in the next build.
  AdapterSpec<g.Generic>(),
], firstTypeId: 50)
void adapters() {}

class Local {
  Local(this.b, this.a);

  final int b;
  final Person a;
  String? _hidden;
  String? c;
  static int shared = 0;

  @override
  String toString() => '$_hidden';
}
