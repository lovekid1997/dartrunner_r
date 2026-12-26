import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';
import 'dart:math' as math;
import 'models.dart';

part 'bodies.g.dart';

@riverpod
String strings(Ref ref) {
  // A comment that is not in the hash.
  final a = 'a' "b" r'\n' '''
multi ${1 + 2} $ref
''';
  /* block */ const b = "é \u00e9 \x41 😀 \$";
  return '$a${b.length}${a}b${'nested ${'x'}'}';
}

@riverpod
Object? expressions(Ref ref, int n) {
  var i = 0, j = -1;
  late final int k;
  k = i++ + ++j - (~i) * 2 ~/ 3 % 4;
  final list = <int>[1, ...[2, 3], ...?null, if (n > 1) 4 else 5, for (var x in [1]) x, for (var y = 0; y < 2; y++) y];
  final map = {'a': 1, if (n case 1) 'b': 2, for (final MapEntry(:key, value: v) in {}.entries) key: v};
  final set = {1, 2}, empty = <int>{}, record = (1, name: 'x', (2,));
  final f = (int a, {int b = 1}) async => a + b;
  int local<T extends num>(T t) => t.toInt();
  final tearOff = local<int>;
  final c = n > 0 ? list[0] : map['a']!;
  final d = n is int && n is! String || !(n == 1) && n != 2;
  final e = (n as num).abs()..toString()..sign;
  final g = ref?..watch(boolsProvider)..read(boolsProvider);
  i += 1; j ??= 2; k; i <<= 1; i >>>= 2; i &= 1 | 2 ^ 3;
  record.$1; record.name; set; empty; f; tearOff; c; d; e; g; #symbol; #a.b;
  return const [Model(1), {1: (2, 3)}, <String>{}];
}

@riverpod
bool bools(Ref ref) => throw UnimplementedError();

@riverpod
Future<int> statements(Ref ref) async {
  outer:
  for (var i = 0, j = 1; i < 3; i++, j--) {
    if (i == 1) continue outer;
    else if (i == 2) { break outer; } else { j++; }
  }
  for (;;) { break; }
  for (final x in [1, 2]) print(x);
  await for (final x in Stream.value(1)) { x; }
  while (false) {}
  do { ; } while (false);
  try { throw 'x'; } on FormatException catch (e, s) { rethrow; } on StateError { } catch (_) { } finally { }
  switch (1) {
    case 1:
    case 2: print('x');
    case > 3 && < 5: break;
    default: return 2;
  }
  assert(true, 'message');
  final v = switch (ref) { final Ref r when r.toString().isEmpty => 1, _ => 2 };
  final (a, b: c) = (1, b: 2);
  var [first, ...rest, _] = [1, 2, 3];
  (first, _) = (2, 3);
  if (v case int(isEven: true) || 3) { yieldNothing(); }
  if (c case final int? x?) x;
  if ([1] case [int? y, ...]) y;
  if ({} case {'a': var z}) z;
  if (v case const (1 + 2)) {}
  if (v case (int q) as int) q;
  if (v case int w!) w;
  return math.max(a, first + rest.length);
}

void yieldNothing() {}

@riverpod
Stream<int> generator(Ref ref, {required Kind kind}) async* {
  yield 1;
  yield* Stream.fromIterable([1, 2]);
  await Future<void>.delayed(const Duration(seconds: 1));
}

@riverpod
Iterable<int> syncGenerator(Ref ref) sync* {
  yield switch (Kind.a) { Kind.a => 1, Kind.b => 2 };
}

@riverpod
class Body extends _$Body {
  @override
  FutureOr<int> build() async => await future;

  Future<void> add(int x) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async { return x; });
    super.state;
    this.state.when(data: (d) => d, error: (e, _) => null, loading: () {});
  }

  @protected2
  static int? s = null;
  covariantMethod(covariant int x) {}
  external int ext();
}

const protected2 = 1;
