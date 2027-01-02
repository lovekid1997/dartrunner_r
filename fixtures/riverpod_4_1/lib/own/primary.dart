import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'primary.g.dart';

class Value(final int x, {final String? note});

class const Key(final int id);

enum Kind(final int code) { a(1), b(2) }

@riverpod
Value value(Ref ref, Value other, {Key key = const Key(1), Kind kind = Kind.a}) => other;

@riverpod
Future<List<Value>> values(Ref ref) async => [];

/// A doc.
@riverpod
class Empty() extends _$Empty {
  @override
  int build(Value a, [Kind? kind]) => 1;
}

@Riverpod(keepAlive: true, dependencies: [Empty])
class WithFields([int start = 0]) extends _$WithFields {
  final int first = start;
  @override
  Value build() => Value(first);
  void add() {}
}

@riverpod
class Generic<T extends num>() extends _$Generic<T> {
  @override
  List<T> build() => [];
}

@Riverpod(name: 'renamed')
class const Named.make() extends _$Named {
  this : super();
  Named() : this.make();
  @override
  Stream<Value> build() => const Stream.empty();
}
