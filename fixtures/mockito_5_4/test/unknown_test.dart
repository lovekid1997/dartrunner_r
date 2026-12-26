import 'package:mockito/annotations.dart';
import 'package:mockito_5_4_fixtures/unknown.dart';

T fold<T>(T start, T Function(T, dynamic) step) => start;
Future<V> get<V>(String key) => throw '';

@GenerateMocks([
  Same,
], customMocks: [
  MockSpec<Unknown>(unsupportedMembers: {#call, #current, #cast, #group}, fallbackGenerators: {#fold: fold}),
])
@GenerateNiceMocks([
  MockSpec<Unknown>(
    as: #NiceUnknown,
    unsupportedMembers: {#call, #current, #cast, #fold, #identity},
  ),
  MockSpec<Same<int>>(as: #SameInt),
])
void main() {}
