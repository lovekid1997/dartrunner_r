import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stripped.g.dart';

@riverpod
int FetchUser(Ref ref) => 1;

@Riverpod(dependencies: [FetchUser, FetchController])
class CounterController extends _$CounterController {
  @override
  int build(int id) => 1;
}

@Riverpod(dependencies: [])
class FetchController extends _$FetchController {
  @override
  int build() => 1;
}

@riverpod
class _PrivateNotifier extends _$PrivateNotifier {
  @override
  int build() => 1;
}

Object keep() => _PrivateNotifier();
