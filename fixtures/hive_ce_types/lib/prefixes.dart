import 'dart:async';
import 'dart:core';
import 'dart:core' as core;
import 'dart:typed_data' as data;

import 'package:hive_ce/hive_ce.dart' as hive;

import 'deep/models.dart' as m;
import 'deep/models.dart' show Both;
import 'deep/other.dart' hide Shared;
import 'deep/other.dart' as o show Shared;

part 'prefixes.g.dart';

@hive.HiveType(typeId: 100)
class Prefixes {
  @hive.HiveField(0)
  m.Model? a;
  @hive.HiveField(1)
  m.Box<int>? b;
  @hive.HiveField(2)
  List<m.Model> c = [];
  @hive.HiveField(3)
  Map<m.Model, m.Box<m.Model?>?>? d;
  @hive.HiveField(4)
  Both? e;
  @hive.HiveField(5)
  m.Both? f;
  @hive.HiveField(6)
  o.Shared? g;
  @hive.HiveField(7)
  OnlyOther<String, m.Model>? h;
  @hive.HiveField(8)
  Set<m.Box<int>?>? i;
  @hive.HiveField(9)
  data.Uint8List? j;
  @hive.HiveField(10)
  data.ByteData? k;
  @hive.HiveField(11)
  Future<int>? l;
  @hive.HiveField(12)
  core.Duration? m1;
  @hive.HiveField(13)
  Comparable<int>? n;
  @hive.HiveField(14)
  hive.HiveList<m.Item>? p;
  @hive.HiveField(15)
  m.Kind q = m.Kind.a;
  @hive.HiveField(16)
  Own<m.Model>? r;
  @hive.HiveField(17)
  m.Alias? s;
}

class Own<T> {}
