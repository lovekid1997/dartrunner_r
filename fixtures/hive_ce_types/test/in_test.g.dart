// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'in_test.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ATestAdapter extends TypeAdapter<InTest> {
  @override
  final int typeId = 120;

  @override
  InTest read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InTest()..a = (fields[0] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, InTest obj) {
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
      other is ATestAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
