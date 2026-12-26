import 'dart:async';

import 'hidden.dart';
import 'other.dart' as o;

extension type Id(int value) {}
extension type Name(String value) implements String {}
extension type Boxed(Entry entry) {}
extension type Wrapped(Id id) {}
extension type Secret(_Private value) {}
extension type Pair((int, Entry) value) {}
extension type MaybeId(int? value) {}

class _Private {}

class Entry {
  const Entry(this.name, {this.size = 1, this.tags = const []});
  const Entry.named({this.name = '', this.size = 2, this.tags = const []});
  static const empty = Entry('');
  final String name;
  final int size;
  final List<String> tags;
}

typedef Json = Map<String, dynamic>;
typedef Callback<T> = void Function(T value);
typedef Point = ({int x, int y});
typedef EntryAlias = Entry;

abstract class Types {
  Id id();
  Name name(Name name);
  Boxed boxed();
  Wrapped wrapped();
  Pair pair();
  MaybeId maybeId();
  Future<Id> later();
  List<Id> many();
  Id get current;
  set current(Id value);
  RegExp get pattern;
  RegExp? maybePattern();
  MapEntry<String, int> entry();
  MapEntry<Id, List<Entry>> entries();
  MapEntry<T, List<T>> generic<T>(T value);
  Future<MapEntry<String, Entry>> futureEntry();
  Point point(Point p);
  (int, Entry) record();
  Json json();
  Callback<Entry> callback(Callback<int> c);
  EntryAlias alias(EntryAlias a);
  FutureOr<Id> maybeLater();
  void Function(int, {required String name}) function();
  Stream<Entry> stream();
  Uri uri();
  DateTime date();
  Duration duration();
}

abstract class Wildcards {
  int one(int _);
  int two(int _, String _);
  int mixed(int a, [int _ = 1]);
  int function(int Function(int _, String b) f);
  int Function(int, String) returned();
  set value(int _);
  int unnamed(int a, {int b});
}

abstract class Defaults {
  int text([String a = r'$a', String b = 'it\'s', String c = "\"\n", String d = r'\d', String e = 'x']);
  int entry({Entry a = const Entry('a', tags: ['\$x', 'y'], size: 3), Entry b = const Entry.named(size: 4, name: 'n'), Entry c = Entry.empty});
  int parts([Part a = const Part(1), o.Other b = o.other, List<Entry> c = const [Entry('z')]]);
}

abstract class Fields {
  int counter = 0;
  late final String label;
  Hidden? hidden;
  Entry entry = const Entry('');
}

class Generic<T extends Object> {
  T get value => throw UnimplementedError();
  T? find(T key, {List<T> all = const []}) => null;
  Map<T, Entry> index<K extends Comparable<K>>(K key) => {};
}

class Box<T> extends Generic<List<Object>> {
  T open() => throw UnimplementedError();
}

typedef StringBox = Box<String>;
typedef Sorted<T extends Comparable<Object>> = Box<T>;

class WithToString {
  @override
  String toString({int depth = 1, Entry? entry}) => '';
}

abstract class Fakes {
  WithToString withToString();
  Generic<Entry> generic();
  Box<int> box();
  Future<Generic<int>> future();
}

abstract class Private {
  _Private secret();
  void take(_Private p);
  Secret wrapped();
}

abstract class First {
  Future<void> both([int? a, String b = 'x']);
  Object? same([int? a]);
  void named({int? a});
  void declared([int? a]);
  int narrower([int? a]);
}

abstract class Second {
  Future both([int? a, String b = 'y']);
  Object? same([int? a]);
  dynamic named({int? a});
  dynamic declared([int? a]);
  num narrower([int? a]);
}

abstract class Merged implements First, Second {
  @override
  void declared([int? a]);
}

abstract class Swapped extends Second implements First {}

/// {@template unclosed}
/// Since build_resolvers 2.4.4, this is no error.
abstract class Below extends Merged {}
