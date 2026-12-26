import 'other types.dart';
import 'package:mockito/annotations.dart' as a;

class Fake {}

class Conflicts {
  void Object() {}
  void Invocation() {}
  Fake fake() => Fake();
  Escaped escaped() => Escaped();
}

@MoreMocks([a.MockSpec<Conflicts>()])
void main() {}
