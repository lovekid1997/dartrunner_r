import 'package:mockito/annotations.dart';
import 'package:mockito_5_9_fixtures/api.dart';
import 'package:mockito_5_9_fixtures/values.dart';

@GenerateNiceMocks([
  MockSpec<Box<Meters>>(),
  MockSpec<Box<List<Label>>>(as: #MockLabels),
])
void main() {}
