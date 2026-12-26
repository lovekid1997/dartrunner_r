part of 'local_test.dart';

@GenerateNiceMocks([MockSpec<Service>()])
const inPart = 1;

@GenerateNiceMocks([MockSpec<Own>()])
int get accessor => 1;

class Own {
  Own copy() => this;
  Inside inside() => Inside();
}
