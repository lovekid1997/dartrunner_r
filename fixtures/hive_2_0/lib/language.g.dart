// GENERATED CODE - DO NOT MODIFY BY HAND
// @dart=2.17

part of 'language.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OldLanguageAdapter extends TypeAdapter<OldLanguage> {
  @override
  final int typeId = 70;

  @override
  OldLanguage read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OldLanguage()
      ..a = (fields[0] as List?)
          ?.map((dynamic e) => (e as List).cast<int>())
          .toList()
      ..b = (fields[1] as List?)
          ?.map((dynamic e) => (e as List?)?.cast<int>())
          .toSet()
      ..c = (fields[2] as List?)?.map((dynamic e) => (e as List).cast<int>());
  }

  @override
  void write(BinaryWriter writer, OldLanguage obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b?.toList())
      ..writeByte(2)
      ..write(obj.c?.toList());
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OldLanguageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
