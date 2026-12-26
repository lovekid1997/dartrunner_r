import 'package:mockito/annotations.dart';
import 'package:mockito_5_9_fixtures/api.dart';
import 'package:mockito_5_9_fixtures/values.dart';

@GenerateNiceMocks([
  MockSpec<Sealed>(),
  MockSpec<Proto>(),
  MockSpec<Frozen>(),
  MockSpec<Measures>(),
  MockSpec<Numbers>(),
  MockSpec<Both>(),
])
void main() {}
