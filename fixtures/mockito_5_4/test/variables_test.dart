import 'package:mockito/annotations.dart';
import 'package:mockito_5_4_fixtures/types.dart';
import 'package:mockito_5_4_fixtures/unknown.dart';

T fold<T>(T start, T Function(T, dynamic) step) => start;

// Until 5.4.0, a member that returns a type variable has no value.
@GenerateNiceMocks([
  MockSpec<Holder>(unsupportedMembers: {#a, #b}),
  MockSpec<Same>(unsupportedMembers: {#shadow}),
])
@GenerateMocks([], customMocks: [
  MockSpec<Unknown>(
    unsupportedMembers: {#call, #current, #cast, #identity},
    fallbackGenerators: {#fold: fold},
  ),
])
void main() {}
