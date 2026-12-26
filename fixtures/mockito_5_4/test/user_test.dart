import 'package:mockito/annotations.dart';
import 'package:mockito_5_4_fixtures/user.dart';

@GenerateMocks([Plain])
@GenerateNiceMocks([
  MockSpec<User>(unsupportedMembers: {#when, #maybeWhen, #map, #maybeMap}),
  MockSpec<Point>(),
])
void main() {}
