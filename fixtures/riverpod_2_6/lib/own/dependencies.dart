import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'models.dart';
import 'names2.dart';
import 'names2.dart' as other;

part 'dependencies.g.dart';

const alive = Riverpod(keepAlive: true);
const alsoAlive = alive;
const none = <Object>[];

@alive
int constant(Ref ref) => 1;

@alsoAlive
int constant2(Ref ref) => 1;

@Riverpod()
int called(Ref ref) => 1;

@Riverpod(keepAlive: false)
int nullDependencies(Ref ref) => 1;

@Riverpod(dependencies: [])
int empty(Ref ref) => 1;

@Riverpod(dependencies: [empty])
int single(Ref ref) => 1;

@Riverpod(dependencies: [empty, single, single])
int twice(Ref ref) => 1;

@Riverpod(dependencies: [empty, single, twice])
int three(Ref ref, int a) => 1;

@Riverpod(dependencies: [three, single, twice, Notifier, FamilyNotifier])
int five(Ref ref) => 1;

@Riverpod(dependencies: [elsewhere, Elsewhere, empty, single], keepAlive: true)
class Notifier extends _$Notifier {
  @override
  int build() => 1;
}

@Riverpod(dependencies: [_hidden])
class FamilyNotifier extends _$FamilyNotifier {
  @override
  Future<int> build(int a) async => 1;
}

@Riverpod(dependencies: [])
int _hidden(Ref ref) => 1;

@deprecated
@riverpod
@pragma('x')
int annotated(Ref ref) => limit;

@riverpod
@alive
int two(Ref ref) => 1;

@Riverpod(dependencies: [])
external int scoped(Ref ref);

@riverpod
external Future<Model> scopedFuture(Ref ref);

@riverpod
external int scopedFamily(Ref ref, int a);
