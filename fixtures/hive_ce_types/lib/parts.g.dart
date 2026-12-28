// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'parts.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class Custom61 extends TypeAdapter<FirstClass> {
  @override
  final int typeId = 61;

  @override
  FirstClass read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FirstClass()..a = (fields[0] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, FirstClass obj) {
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
      other is Custom61 &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FirstEnumAdapter extends TypeAdapter<FirstEnum> {
  @override
  final int typeId = 60;

  @override
  FirstEnum read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return FirstEnum.a;
      default:
        return FirstEnum.a;
    }
  }

  @override
  void write(BinaryWriter writer, FirstEnum obj) {
    switch (obj) {
      case FirstEnum.a:
        writer.writeByte(0);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FirstEnumAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SecondClassAdapter extends TypeAdapter<SecondClass> {
  @override
  final int typeId = 63;

  @override
  SecondClass read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SecondClass()..a = (fields[0] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, SecondClass obj) {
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
      other is SecondClassAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SecondEnumAdapter extends TypeAdapter<SecondEnum> {
  @override
  final int typeId = 62;

  @override
  SecondEnum read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SecondEnum.a;
      default:
        return SecondEnum.a;
    }
  }

  @override
  void write(BinaryWriter writer, SecondEnum obj) {
    switch (obj) {
      case SecondEnum.a:
        writer.writeByte(0);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SecondEnumAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
