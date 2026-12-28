// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlainAdapter extends TypeAdapter<Plain> {
  @override
  final int typeId = 30;

  @override
  Plain read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Plain.a;
      case 3:
        return Plain.b;
      default:
        return Plain.a;
    }
  }

  @override
  void write(BinaryWriter writer, Plain obj) {
    switch (obj) {
      case Plain.a:
        writer.writeByte(0);
      case Plain.b:
        writer.writeByte(3);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlainAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WithDefaultAdapter extends TypeAdapter<WithDefault> {
  @override
  final int typeId = 31;

  @override
  WithDefault read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return WithDefault.b;
      case 1:
        return WithDefault.a;
      case 2:
        return WithDefault.c;
      case 4:
        return WithDefault.d;
      default:
        return WithDefault.b;
    }
  }

  @override
  void write(BinaryWriter writer, WithDefault obj) {
    switch (obj) {
      case WithDefault.b:
        writer.writeByte(0);
      case WithDefault.a:
        writer.writeByte(1);
      case WithDefault.c:
        writer.writeByte(2);
      case WithDefault.d:
        writer.writeByte(4);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WithDefaultAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MembersCodec extends TypeAdapter<Members> {
  @override
  final int typeId = 32;

  @override
  Members read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Members.one;
      case 1:
        return Members.two;
      default:
        return Members.one;
    }
  }

  @override
  void write(BinaryWriter writer, Members obj) {
    switch (obj) {
      case Members.one:
        writer.writeByte(0);
      case Members.two:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MembersCodec &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
