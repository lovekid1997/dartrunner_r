// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'records.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecordsAdapter extends TypeAdapter<Records> {
  @override
  final int typeId = 80;

  @override
  Records read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Records()
      ..a = fields[0] as (int, String?)?
      ..b = fields[1] as ({int? a, String b})
      ..c = (fields[2] as List?)?.cast<(int?,)>();
  }

  @override
  void write(BinaryWriter writer, Records obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(2)
      ..write(obj.c);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecordsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SealedAdapter extends TypeAdapter<Sealed> {
  @override
  final int typeId = 81;

  @override
  Sealed read(BinaryReader reader) {
    return Sealed();
  }

  @override
  void write(BinaryWriter writer, Sealed obj) {
    writer.writeByte(0);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SealedAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
