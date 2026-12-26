import 'package:mockito/annotations.dart';
import 'package:mockito_5_9_fixtures/api.dart';

// ignore: unused_import
import '../support.dart';

abstract class Local implements Models {}

@GenerateNiceMocks([MockSpec<Local>()])
void main() {}
