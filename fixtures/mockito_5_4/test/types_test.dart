import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito_5_4_fixtures/types.dart';
import 'package:mockito_5_4_fixtures/user.dart';

Future<T> generate<T extends Object>(String key, [T? fallback]) => throw '';

@GenerateNiceMocks([
  MockSpec<Repository>(),
  MockSpec<Repository<String, User>>(as: #MockUserRepository),
  MockSpec<Counter>(onMissingStub: OnMissingStub.throwException),
  MockSpec<Holder<int, User?>>(),
])
@GenerateMocks([
  http.Client,
  Reader,
], customMocks: [
  MockSpec<Counter>(as: #StrictCounter),
  MockSpec<http.BaseClient>(unsupportedMembers: {#send}),
])
void main() {}
