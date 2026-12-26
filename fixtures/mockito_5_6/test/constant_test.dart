import 'package:mockito/annotations.dart';
import 'package:mockito_5_6_fixtures/api.dart';

const shared = Entry('shared', tags: ['t'], size: 9);

abstract class Constant {
  int constant([Entry a = shared]);
}

@GenerateNiceMocks([MockSpec<Constant>()])
void main() {}
