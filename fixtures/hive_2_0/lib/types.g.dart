// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'types.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ListsAdapter extends TypeAdapter<Lists> {
  @override
  final int typeId = 10;

  @override
  Lists read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Lists()
      ..a = (fields[0] as List).cast<int>()
      ..b = (fields[1] as List?)?.cast<int?>()
      ..c = (fields[2] as List)
          .map((dynamic e) => (e as List?)?.cast<int?>())
          .toList()
      ..d = (fields[3] as List?)
          ?.map((dynamic e) => (e as Map).map((dynamic k, dynamic v) =>
              MapEntry(k as String, (v as List).cast<double>())))
          ?.toList()
      ..e = (fields[4] as List).cast<String>()
      ..f = (fields[5] as List?)
          ?.map((dynamic e) => (e as List).cast<String>())
          ?.toSet()
      ..g = (fields[6] as List).cast<int>()
      ..h = (fields[7] as List).map((dynamic e) => (e as List).cast<int>())
      ..i = (fields[8] as List?)?.cast<int>()
      ..j = (fields[9] as List).map((dynamic e) => (e as List).cast<int>())
      ..k = (fields[10] as List).cast<dynamic>()
      ..l = (fields[11] as List).cast<String>()
      ..m = (fields[12] as List?)?.cast<int>()
      ..n = (fields[13] as List?)
          ?.map((dynamic e) => (e as List).cast<int>())
          ?.toSet();
  }

  @override
  void write(BinaryWriter writer, Lists obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d)
      ..writeByte(4)
      ..write(obj.e.toList())
      ..writeByte(5)
      ..write(obj.f?.toList())
      ..writeByte(6)
      ..write(obj.g.toList())
      ..writeByte(7)
      ..write(obj.h.toList())
      ..writeByte(8)
      ..write(obj.i?.toList())
      ..writeByte(9)
      ..write(obj.j.toList())
      ..writeByte(10)
      ..write(obj.k)
      ..writeByte(11)
      ..write(obj.l)
      ..writeByte(12)
      ..write(obj.m)
      ..writeByte(13)
      ..write(obj.n?.toList());
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BytesAdapter extends TypeAdapter<Bytes> {
  @override
  final int typeId = 11;

  @override
  Bytes read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Bytes()
      ..a = fields[0] as Uint8List
      ..b = fields[1] as Uint8List?
      ..c = (fields[2] as List).cast<Uint8List>()
      ..d = (fields[3] as Map?)
          ?.map((dynamic k, dynamic v) => MapEntry(k as int, v as Uint8List?))
      ..e = fields[4] as ByteData?;
  }

  @override
  void write(BinaryWriter writer, Bytes obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d)
      ..writeByte(4)
      ..write(obj.e);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BytesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MapsAdapter extends TypeAdapter<Maps> {
  @override
  final int typeId = 12;

  @override
  Maps read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Maps()
      ..a = (fields[0] as Map).cast<String, int>()
      ..b = (fields[1] as Map?)?.cast<String, dynamic>()
      ..c = (fields[2] as Map).map((dynamic k, dynamic v) =>
          MapEntry(k as String, (v as List).cast<int>()))
      ..d = (fields[3] as Map?)?.map((dynamic k, dynamic v) =>
          MapEntry((k as List).cast<int?>(), (v as Map).cast<int, bool?>()))
      ..e = (fields[4] as Map).cast<dynamic, dynamic>()
      ..f = (fields[5] as Map?)?.cast<int, String?>()
      ..g = (fields[6] as Map?)?.map(
          (dynamic k, dynamic v) => MapEntry(k as Uint8List, v as Object?));
  }

  @override
  void write(BinaryWriter writer, Maps obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d)
      ..writeByte(4)
      ..write(obj.e)
      ..writeByte(5)
      ..write(obj.f)
      ..writeByte(6)
      ..write(obj.g);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class HiveListsAdapter extends TypeAdapter<HiveLists> {
  @override
  final int typeId = 13;

  @override
  HiveLists read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveLists(
      (fields[0] as HiveList).castHiveList(),
      (fields[1] as HiveList?)?.castHiveList(),
    )
      ..c = (fields[2] as List?)
          ?.map((dynamic e) => (e as HiveList?)?.castHiveList())
          ?.toList()
      ..d = (fields[3] as HiveList?)?.castHiveList();
  }

  @override
  void write(BinaryWriter writer, HiveLists obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveListsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OthersAdapter extends TypeAdapter<Others> {
  @override
  final int typeId = 14;

  @override
  Others read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Others()
      ..a = fields[0] as dynamic
      ..b = fields[1] as Object?
      ..c = fields[2] as Object
      ..d = fields[3] as void Function(int, {String b})?
      ..e = fields[4] as int Function(int)?
      ..f = fields[5] as Box2<int, Box2<String, int>>?
      ..g = fields[6] as DateTime
      ..h = fields[7] as Null
      ..i = fields[8] as Future<int>?
      ..j = (fields[9] as List).cast<int?>();
  }

  @override
  void write(BinaryWriter writer, Others obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d)
      ..writeByte(4)
      ..write(obj.e)
      ..writeByte(5)
      ..write(obj.f)
      ..writeByte(6)
      ..write(obj.g)
      ..writeByte(7)
      ..write(obj.h)
      ..writeByte(8)
      ..write(obj.i)
      ..writeByte(9)
      ..write(obj.j);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OthersAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GenericAdapter extends TypeAdapter<Generic> {
  @override
  final int typeId = 15;

  @override
  Generic read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Generic(
      fields[0] as T,
      fields[1] as T?,
      fields[2] as L,
      (fields[3] as List).cast<T?>(),
    );
  }

  @override
  void write(BinaryWriter writer, Generic obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c)
      ..writeByte(3)
      ..write(obj.d);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenericAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
