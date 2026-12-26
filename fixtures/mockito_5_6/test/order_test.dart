import 'package:mockito/annotations.dart';
import 'package:mockito_5_6_fixtures/api.dart';

@GenerateMocks([Fields])
typedef A = int;

@GenerateMocks([Wildcards])
const b = 1;

@GenerateMocks([Fakes])
void c() {}

@GenerateMocks([WithToString])
int get d => 1;

@GenerateNiceMocks([MockSpec<Defaults>()])
class E {}

@GenerateNiceMocks([MockSpec<Generic>()])
extension on int {}
