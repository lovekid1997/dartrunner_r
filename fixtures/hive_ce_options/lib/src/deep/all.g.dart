// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class AAdapter extends TypeAdapter<A> {
  @override
  final typeId = 10;

  @override
  A read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return A(kept: (fields[0] as num).toInt())
      ..other = (fields[1] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, A obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.kept)
      ..writeByte(1)
      ..write(obj.other);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BAdapter extends TypeAdapter<B> {
  @override
  final typeId = 13;

  @override
  B read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return B(fields[0] == null ? 1 : (fields[0] as num).toInt());
  }

  @override
  void write(BinaryWriter writer, B obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.a);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CAdapter extends TypeAdapter<C> {
  @override
  final typeId = 15;

  @override
  C read(BinaryReader reader) {
    reader.readByte();
    return C();
  }

  @override
  void write(BinaryWriter writer, C obj) {
    writer.writeByte(0);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EAdapter extends TypeAdapter<E> {
  @override
  final typeId = 16;

  @override
  E read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return E.one;
      case 1:
        return E.three;
      default:
        return E.one;
    }
  }

  @override
  void write(BinaryWriter writer, E obj) {
    switch (obj) {
      case E.one:
        writer.writeByte(0);
      case E.three:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
