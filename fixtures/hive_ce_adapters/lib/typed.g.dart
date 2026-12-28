// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'typed.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TypedAdapter extends TypeAdapter<Typed> {
  @override
  final typeId = 200;

  @override
  Typed read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        default:
          reader.read();
      }
    }
    return Typed()..a = (field0 as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, Typed obj) {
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
      other is TypedAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
