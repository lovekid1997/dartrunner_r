import 'dart:async';

/// Types that a mock cannot know.
abstract class Unknown<V> {
  Future<V> get(String key);
  FutureOr<V> maybe();
  V call();
  V get current;
  R fold<R>(R start, R Function(R acc, V value) step);
  T cast<T extends V>();
  Future<Map<K, T>> group<K, T extends Comparable<K>>(K Function(T) key);
  T Function<T>(T) get identity;
  List<T> Function<T extends num>([T? a, int b]) positional();
  bool Function<V>(V, {required int code, V? other}) named();
}

class Same<T> {
  T1 shadow<T1>(T value, T1 Function<T>(T) f) => throw '';
  Same<T> again<T>(T other) => throw '';
  void nested(void Function(void Function(T)) f) {}
}
