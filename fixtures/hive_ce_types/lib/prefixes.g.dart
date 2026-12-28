// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'prefixes.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PrefixesAdapter extends TypeAdapter<Prefixes> {
  @override
  final int typeId = 100;

  @override
  Prefixes read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Prefixes()
      ..a = fields[0] as m.Model?
      ..b = fields[1] as m.Box?
      ..c = (fields[2] as List).cast<m.Model>()
      ..d = (fields[3] as Map?)?.cast<m.Model, m.Box?>()
      ..e = fields[4] as m.Both?
      ..f = fields[5] as m.Both?
      ..g = fields[6] as o.Shared?
      ..h = fields[7] as OnlyOther?
      ..i = (fields[8] as Set?)?.cast<m.Box?>()
      ..j = fields[9] as data.Uint8List?
      ..k = fields[10] as data.ByteData?
      ..l = fields[11] as Future?
      ..m1 = fields[12] as Duration?
      ..n = fields[13] as Comparable?
      ..p = (fields[14] as HiveList?)?.castHiveList()
      ..q = fields[15] as m.Kind
      ..r = fields[16] as Own<Model>?
      ..s = fields[17] as m.Box?;
  }

  @override
  void write(BinaryWriter writer, Prefixes obj) {
    writer
      ..writeByte(18)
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
      ..write(obj.j)
      ..writeByte(10)
      ..write(obj.k)
      ..writeByte(11)
      ..write(obj.l)
      ..writeByte(12)
      ..write(obj.m1)
      ..writeByte(13)
      ..write(obj.n)
      ..writeByte(14)
      ..write(obj.p)
      ..writeByte(15)
      ..write(obj.q)
      ..writeByte(16)
      ..write(obj.r)
      ..writeByte(17)
      ..write(obj.s);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrefixesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
