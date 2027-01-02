// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'types.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SimpleAdapter extends TypeAdapter<Simple> {
  @override
  final typeId = 1;

  @override
  Simple read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        default:
          reader.read();
      }
    }
    return Simple(
      (field0 as num).toInt(),
      y: field1 as String?,
      z: field2 == null ? 5 : (field2 as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, Simple obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.x)
      ..writeByte(1)
      ..write(obj.y)
      ..writeByte(2)
      ..write(obj.z);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SimpleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MixedAdapter extends TypeAdapter<Mixed> {
  @override
  final typeId = 2;

  @override
  Mixed read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field1, field4, field7, field9;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 1:
          field1 = reader.read();
        case 4:
          field4 = reader.read();
        case 7:
          field7 = reader.read();
        case 9:
          field9 = reader.read();
        default:
          reader.read();
      }
    }
    return Mixed(
      (field1 as num).toInt(),
      (field4 as List).cast<Simple>(),
      key: field9 as String?,
    )..later = (field7 as num?)?.toDouble();
  }

  @override
  void write(BinaryWriter writer, Mixed obj) {
    writer
      ..writeByte(4)
      ..writeByte(1)
      ..write(obj.a)
      ..writeByte(4)
      ..write(obj.all)
      ..writeByte(7)
      ..write(obj.later)
      ..writeByte(9)
      ..write(obj.key);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MixedAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ConstantAdapter extends TypeAdapter<Constant> {
  @override
  final typeId = 4;

  @override
  Constant read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        default:
          reader.read();
      }
    }
    return Constant(field0 as Level, (field1 as Set?)?.cast<int>());
  }

  @override
  void write(BinaryWriter writer, Constant obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.level)
      ..writeByte(1)
      ..write(obj.set);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConstantAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EmptyAdapter extends TypeAdapter<Empty> {
  @override
  final typeId = 5;

  @override
  Empty read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    for (var i = 0; i < numOfFields; i++) {
      reader
        ..readByte()
        ..read();
    }
    return Empty();
  }

  @override
  void write(BinaryWriter writer, Empty obj) {
    writer.writeByte(0);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmptyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LevelAdapter extends TypeAdapter<Level> {
  @override
  final typeId = 3;

  @override
  Level read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Level.low;
      case 1:
        return Level.high;
      default:
        return Level.high;
    }
  }

  @override
  void write(BinaryWriter writer, Level obj) {
    switch (obj) {
      case Level.low:
        writer.writeByte(0);
      case Level.high:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LevelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
