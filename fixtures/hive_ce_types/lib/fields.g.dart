// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'fields.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EmptyAdapter extends TypeAdapter<Empty> {
  @override
  final int typeId = 0;

  @override
  Empty read(BinaryReader reader) {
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

class OtherName extends TypeAdapter<Mixed> {
  @override
  final int typeId = 1;

  @override
  Mixed read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Mixed(
      fields[0] as String,
      named: fields[5] as String,
      optional: fields[2] == null ? 3 : (fields[2] as num?)?.toInt(),
    )
      ..later = (fields[3] as num?)?.toDouble()
      ..last = fields[4] as bool;
  }

  @override
  void write(BinaryWriter writer, Mixed obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.first)
      ..writeByte(2)
      ..write(obj.optional)
      ..writeByte(3)
      ..write(obj.later)
      ..writeByte(4)
      ..write(obj.last)
      ..writeByte(5)
      ..write(obj.named);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OtherName &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AccessorsAdapter extends TypeAdapter<Accessors> {
  @override
  final int typeId = 2;

  @override
  Accessors read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Accessors()
      ..a = (fields[1] as num).toInt()
      ..onlySetter = fields[3] as num?;
  }

  @override
  void write(BinaryWriter writer, Accessors obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.a)
      ..writeByte(4)
      ..write(obj.half);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccessorsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PrivateName1Adapter extends TypeAdapter<_Private$Name_1> {
  @override
  final int typeId = 3;

  @override
  _Private$Name_1 read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _Private$Name_1().._hidden = (fields[0] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, _Private$Name_1 obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj._hidden);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrivateName1Adapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AbstractAdapter extends TypeAdapter<Abstract> {
  @override
  final int typeId = 4;

  @override
  Abstract read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Abstract(
      (fields[0] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, Abstract obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.number);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AbstractAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PositionalAdapter extends TypeAdapter<Positional> {
  @override
  final int typeId = 5;

  @override
  Positional read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Positional(
      (fields[0] as num?)?.toInt(),
      fields[1] == null ? 1 : (fields[1] as num).toInt(),
    )..c = (fields[255] as num).toInt();
  }

  @override
  void write(BinaryWriter writer, Positional obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.a)
      ..writeByte(1)
      ..write(obj.b)
      ..writeByte(255)
      ..write(obj.c);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PositionalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OtherTypeAdapter extends TypeAdapter<OtherType> {
  @override
  final int typeId = 6;

  @override
  OtherType read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OtherType(
      (fields[0] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, OtherType obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.value);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OtherTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SeveralAdapter extends TypeAdapter<Several> {
  @override
  final int typeId = 7;

  @override
  Several read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Several()
      ..a = (fields[1] as num?)?.toInt()
      ..b = (fields[9] as num?)?.toInt();
  }

  @override
  void write(BinaryWriter writer, Several obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.a)
      ..writeByte(9)
      ..write(obj.b);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeveralAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
