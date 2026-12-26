import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'annotated.dart' as p;

part 'prefixed.g.dart';

@Riverpod(dependencies: [p.ScopedFamily, Local], retry: p.retry)
Future<int> prefixed(Ref ref) async => 1;

@Riverpod(dependencies: [], retry: Retries.never)
class Local extends _$Local {
  @override
  int build() => 1;
}

class Retries {
  static Duration? never(int count, Object error) => null;
}
