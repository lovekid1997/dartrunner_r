import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'names.g.dart';

@riverpod
int _private(Ref ref) => 1;

@riverpod
int _privateFamily(Ref ref, int a) => 1;

@riverpod
int UpperCase(Ref ref) => 1;

@riverpod
int a(Ref ref) => 1;

@riverpod
int with$dollar(Ref ref) => 1;

@riverpod
int $leading(Ref ref) => 1;

@riverpod
int $leadingFamily(Ref ref, int $a, int _b) => 1;

@riverpod
int _1digit(Ref ref) => 1;

@riverpod
int __twice(Ref ref) => 1;

@riverpod
class _Private extends _$Private {
  @override
  int build() => 1;
}

@riverpod
class _PrivateFamily extends _$PrivateFamily {
  @override
  int build(int a) => 1;
}

@riverpod
class lower extends _$lower {
  @override
  int build() => 1;
}

@riverpod
class ABC extends _$ABC {
  @override
  int build(int x) => 1;
}

@riverpod
int aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces(Ref ref, int aLongParameterName, String anotherLongParameterName) => 1;

@riverpod
Future<Map<String, List<Set<int>>>> anotherVeryLongNameOfAProviderWithAVeryLongType(Ref ref) async => {};
