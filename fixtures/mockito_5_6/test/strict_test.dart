import 'package:mockito/annotations.dart';
import 'package:mockito_5_6_fixtures/api.dart';

@GenerateMocks([Types, Generic, Box, WithToString], customMocks: [
  MockSpec<StringBox>(as: #MockStringBox),
  MockSpec<Box<Point>>(as: #MockPoints),
  MockSpec<Box<(Id, EntryAlias)>>(as: #MockRecords),
])
void main() {}
