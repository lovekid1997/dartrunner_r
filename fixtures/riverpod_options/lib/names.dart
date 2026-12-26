import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'names.g.dart';

@Riverpod(keepAlive: true)
int _private(dynamic ref) => 1;

@Riverpod(dependencies: [_private, _privateFamily, UPPER, Named_])
int _privateFamily2(dynamic ref, int a, {String? b}) => a;

@riverpod
int _privateFamily(dynamic ref, int a) => a;

@riverpod
class UPPER extends _$UPPER {
  @override
  int build([int a = 1]) => a;
}

@Riverpod(dependencies: [])
class Named_ extends _$Named_ {
  @override
  Stream<String> build() => const Stream.empty();
}

@riverpod
class _Hidden extends _$Hidden {
  @override
  int build() => 1;
}

@riverpod
class _HiddenFamily extends _$HiddenFamily {
  @override
  Future<int> build(int a) async => a;
}
