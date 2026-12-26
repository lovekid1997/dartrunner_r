import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'user.dart';
export 'user.dart' show Plain;

typedef Json = Map<String, dynamic>;
typedef Callback<T> = FutureOr<void> Function(T value,
    {required int code, String? reason});
typedef _Hidden = int Function(String);
typedef StringReader = Reader<String>;
typedef Pair<T extends Object> = Holder<T, List<T>>;

enum Level {
  low,
  high;

  bool get isHigh => this == high;
}

enum Planet implements Comparable<Planet> {
  mars(1.5);

  const Planet(this.mass);
  final double mass;

  @override
  int compareTo(Planet other) => 0;
}

class Shape {}

mixin Named {
  String get label;
}

abstract class Reader<T extends Object> {
  Future<T> read(String key, [T? fallback]);
}

class Holder<A, B> {
  Holder(this.a, this.b);
  A a;
  final B b;
  Holder<B, A> swap() => Holder(b, a);
}

abstract class Repository<K extends Comparable<K>, V>
    with Named
    implements Reader<Object> {
  Repository(this.client);
  final HttpClient client;
  late int counter;
  Level level = Level.low;
  static int instances = 0;
  Future<List<V>> all(
      {int page = 1,
      int size = 20,
      Duration timeout = const Duration(seconds: 30)});
  Future<V?> find(K key);
  Stream<Map<K, V>> watch({bool Function(V value)? where});
  Future<void> save(V value,
      {Encoding encoding = utf8, List<int> bytes = const [1, 2, 3]});
  void close([String reason = r'a $b "c" \n']);
  User? user(Plain plain);
  User makeUser();
  Shape shape();
  Uint8List bytes(ByteData data);
  Callback<V> callback(Callback<V>? other);
  Json toJson();
  set only(String value);
  String operator [](int index);
  void operator []=(int index, String value);
  Repository<K, V> operator +(Repository<K, V> other);
  Repository<K, V> operator -();
  bool operator <(Object other);
  @override
  bool operator ==(Object other);
  Iterable<Set<Level>> levels(
      {required Set<Level> of,
      Map<String, Level> named = const {'a': Level.high}});
  dynamic anything(dynamic x);
  Never fail();
  Function plainFunction();
  Type type(Type t);
  Symbol symbol();
  num number();
  Object object(Object o);
  Object? nothing();
  Null none(Null value);
  int Function(int, [String])? get optionalFunction;
  void Function() get action;
  _Hidden hidden(_Hidden other);
  Completer<V> completer();
  double ratio({double a = 1.5, double b = double.infinity, int c = -1});
  Planet planet([Planet planet = Planet.mars]);
  @override
  String toString({bool deep = false});
}

class Counter {
  int _value = 0;
  int get value => _value;
  int _private() => 0;
  void increment() => _value += _private();
  bool? flag;
  final List<int> items = [];
  Future<int>? pending;
  static void reset() {}
  // These hide names of dart:core.
  void print(Object? object) {}
  bool identical(int a, int b) => a == b;
  String override() => '';
}
