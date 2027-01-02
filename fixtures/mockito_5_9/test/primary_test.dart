import 'package:mockito/annotations.dart';
import 'package:mockito_5_9_fixtures/primary.dart';

class Local(final int a, {required var List<Local>? others}) {
  Local? next(Local other) => null;
}

@GenerateMocks([Api, Base, Point, Service, Local])
@GenerateNiceMocks([
  MockSpec<Api>(as: #NiceApi),
  MockSpec<Child<String>>(as: #NiceChild),
  MockSpec<UsesClosed>(),
])
void main() {}
