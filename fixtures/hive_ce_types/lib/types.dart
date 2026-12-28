import 'dart:collection';
import 'dart:typed_data';

import 'package:hive_ce/hive_ce.dart';

part 'types.g.dart';

typedef Callback = void Function(int? a, {String b});
typedef Names = List<String>;

class Box2<T, U> {}

class Pairs<A, B> extends MapBase<B, A> {
  @override
  A? operator [](Object? key) => null;
  @override
  void operator []=(B key, A value) {}
  @override
  void clear() {}
  @override
  Iterable<B> get keys => const [];
  @override
  A? remove(Object? key) => null;
}

class Item extends HiveObject {}

@HiveType(typeId: 10)
class Lists {
  @HiveField(0)
  List<int> a = [];
  @HiveField(1)
  List<int?>? b;
  @HiveField(2)
  List<List<int?>?> c = [];
  @HiveField(3)
  List<Map<String, List<double>>>? d;
  @HiveField(4)
  Set<String> e = {};
  @HiveField(5)
  Set<Set<String>>? f;
  @HiveField(6)
  Iterable<int> g = [];
  @HiveField(7)
  Iterable<Iterable<int>> h = [];
  @HiveField(8)
  Queue<int>? i;
  @HiveField(9)
  Queue<List<int>> j = Queue();
  @HiveField(10)
  List k = [];
  @HiveField(11)
  Names l = [];
  @HiveField(12)
  UnmodifiableListView<int>? m;
  @HiveField(13)
  LinkedHashSet<List<int>>? n;
}

@HiveType(typeId: 11)
class Bytes {
  @HiveField(0)
  Uint8List a = Uint8List(0);
  @HiveField(1)
  Uint8List? b;
  @HiveField(2)
  List<Uint8List> c = [];
  @HiveField(3)
  Map<int, Uint8List?>? d;
  @HiveField(4)
  ByteData? e;
}

@HiveType(typeId: 12)
class Maps {
  @HiveField(0)
  Map<String, int> a = {};
  @HiveField(1)
  Map<String, dynamic>? b;
  @HiveField(2)
  Map<String, List<int>> c = {};
  @HiveField(3)
  Map<List<int?>, Map<int, bool?>>? d;
  @HiveField(4)
  Map e = {};
  @HiveField(5)
  Pairs<int, String?>? f;
  @HiveField(6)
  Map<Uint8List, Object?>? g;
}

@HiveType(typeId: 13)
class HiveLists {
  HiveLists(this.a, this.b);

  @HiveField(0)
  HiveList<Item> a;
  @HiveField(1)
  HiveList<Item>? b;
  @HiveField(2)
  List<HiveList<Item>?>? c;
  @HiveField(3)
  HiveList? d;
}

@HiveType(typeId: 14)
class Others {
  @HiveField(0)
  dynamic a;
  @HiveField(1)
  Object? b;
  @HiveField(2)
  Object c = 0;
  @HiveField(3)
  Callback? d;
  @HiveField(4)
  int? Function(int?)? e;
  @HiveField(5)
  Box2<int?, Box2<String?, int>?>? f;
  @HiveField(6)
  DateTime g = DateTime(0);
  @HiveField(7)
  Null h;
  @HiveField(8)
  Future<int?>? i;
  @HiveField(9)
  var j = <int?>[1];
}

@HiveType(typeId: 15)
class Generic<T, L extends List<int>> {
  Generic(this.a, this.b, this.c, this.d);

  @HiveField(0)
  T a;
  @HiveField(1)
  T? b;
  @HiveField(2)
  L c;
  @HiveField(3)
  List<T?> d;
}
