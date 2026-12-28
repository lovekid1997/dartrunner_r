// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'numbers.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NumbersAdapter extends TypeAdapter<Numbers> {
  @override
  final int typeId = 110;

  @override
  Numbers read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Numbers(
      (fields[5] as num).toInt(),
      b: fields[4] == null ? 1.5 : (fields[4] as num).toDouble(),
      c: fields[3] == null ? limit * 2 : fields[3] as num,
      d: fields[2] == null ? [5] : (fields[2] as List).cast<int>(),
      e: fields[1] == null
          ? const {'a': 1}
          : (fields[1] as Map?)?.cast<String, int>(),
      f: (fields[0] as num?)?.toDouble(),
      g: fields[6] == null ? 'it\'s' : fields[6] as String,
      h: fields[7] == null ? const Duration(seconds: 1) : fields[7] as Duration,
      inherited: fields[8] == null ? 7 : (fields[8] as num).toInt(),
      other: fields[9] == null ? 3 : (fields[9] as num?)?.toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, Numbers obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.f)
      ..writeByte(1)
      ..write(obj.e)
      ..writeByte(2)
      ..write(obj.d)
      ..writeByte(3)
      ..write(obj.c)
      ..writeByte(4)
      ..write(obj.b)
      ..writeByte(5)
      ..write(obj.a)
      ..writeByte(6)
      ..write(obj.g)
      ..writeByte(7)
      ..write(obj.h)
      ..writeByte(8)
      ..write(obj.inherited)
      ..writeByte(9)
      ..write(obj.other);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NumbersAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NothingAdapter extends TypeAdapter<Nothing> {
  @override
  final int typeId = 111;

  @override
  Nothing read(BinaryReader reader) {
    return Nothing();
  }

  @override
  void write(BinaryWriter writer, Nothing obj) {
    writer.writeByte(0);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NothingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnlyIgnoredAdapter extends TypeAdapter<OnlyIgnored> {
  @override
  final int typeId = 112;

  @override
  OnlyIgnored read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnlyIgnored();
  }

  @override
  void write(BinaryWriter writer, OnlyIgnored obj) {
    writer.writeByte(0);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnlyIgnoredAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ShapesAdapter extends TypeAdapter<Shapes> {
  @override
  final int typeId = 113;

  @override
  Shapes read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 1:
        return Shapes.square;
      case 2:
        return Shapes.round;
      case 5:
        return Shapes.fallback;
      default:
        return Shapes.square;
    }
  }

  @override
  void write(BinaryWriter writer, Shapes obj) {
    switch (obj) {
      case Shapes.square:
        writer.writeByte(1);
      case Shapes.round:
        writer.writeByte(2);
      case Shapes.fallback:
        writer.writeByte(5);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShapesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
