@GenerateNiceMocks([MockSpec<Pair>()])
import 'package:mockito/annotations.dart';
@GenerateMocks([], customMocks: [MockSpec<StringReader>(as: #Named, mixingIn: [])])
import 'package:mockito_5_4_fixtures/types.dart';

@GenerateMocks([StringReader])
export 'dart:math';

void main() {}
