import 'package:mockito/annotations.dart';
import 'package:mockito_5_6_fixtures/api.dart';

export 'api_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<Types>(),
  MockSpec<Wildcards>(),
  MockSpec<Defaults>(),
  MockSpec<Fields>(),
  MockSpec<Fakes>(),
  MockSpec<Private>(unsupportedMembers: {#secret, #take, #wrapped}),
])
void main() {}
