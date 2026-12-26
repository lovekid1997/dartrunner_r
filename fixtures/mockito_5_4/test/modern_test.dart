import 'package:mockito/annotations.dart';
import 'package:mockito_5_4_fixtures/modern.dart';

@GenerateNiceMocks([MockSpec<Modern>(), MockSpec<Plug>(), MockSpec<Both>()])
@GenerateMocks([], customMocks: [MockSpec<Modern>(as: #Strict)])
void main() {}
