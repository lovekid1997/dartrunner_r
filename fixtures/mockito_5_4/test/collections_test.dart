import 'dart:collection';

import 'package:mockito/annotations.dart';

@GenerateNiceMocks([
  MockSpec<Queue>(),
  MockSpec<List<int>>(as: #IntList),
  MockSpec<Map>(),
])
void main() {}
