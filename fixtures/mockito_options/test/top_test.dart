import 'package:mockito/annotations.dart';
import 'package:mockito_options_fixtures/thing.dart';
import 'unit/helper.dart';

@GenerateNiceMocks([MockSpec<Thing>(), MockSpec<Helper>()])
void main() {}
