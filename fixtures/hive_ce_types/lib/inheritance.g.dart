// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'inheritance.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ChildAdapter extends TypeAdapter<Child> {
  @override
  final int typeId = 20;

  @override
  Child read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Child(
      (fields[0] as num).toInt(),
      own: (fields[1] as num).toInt(),
    )
      ..name = fields[2] as String?
      ..middle = fields[3] as String
      ..items = (fields[6] as List?)?.cast<T>()
      ..m1 = (fields[20] as num).toInt()
      ..m2 = (fields[22] as num?)?.toInt()
      ..both = (fields[23] as num).toInt();
  }

  @override
  void write(BinaryWriter writer, Child obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.own)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.middle)
      ..writeByte(6)
      ..write(obj.items)
      ..writeByte(20)
      ..write(obj.m1)
      ..writeByte(22)
      ..write(obj.m2)
      ..writeByte(23)
      ..write(obj.both);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChildAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SuperParametersAdapter extends TypeAdapter<SuperParameters> {
  @override
  final int typeId = 21;

  @override
  SuperParameters read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SuperParameters(
      fields[0] as String,
      name: fields[2] as String?,
    )..items = (fields[6] as List?)?.cast<T>();
  }

  @override
  void write(BinaryWriter writer, SuperParameters obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.items);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SuperParametersAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ApplicationAdapter extends TypeAdapter<Application> {
  @override
  final int typeId = 22;

  @override
  Application read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Application(
      (fields[0] as num).toInt(),
    )
      ..name = fields[2] as String?
      ..middle = fields[3] as String
      ..overridden = (fields[4] as num).toInt()
      ..items = (fields[6] as List?)?.cast<T>()
      ..m1 = (fields[20] as num).toInt()
      ..both = (fields[21] as num).toInt();
  }

  @override
  void write(BinaryWriter writer, Application obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.middle)
      ..writeByte(4)
      ..write(obj.overridden)
      ..writeByte(6)
      ..write(obj.items)
      ..writeByte(20)
      ..write(obj.m1)
      ..writeByte(21)
      ..write(obj.both);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplicationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SetterBelowAdapter extends TypeAdapter<SetterBelow> {
  @override
  final int typeId = 23;

  @override
  SetterBelow read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SetterBelow(
      (fields[0] as List).cast<int>(),
    )
      ..items = (fields[6] as List?)?.cast<T>()
      ..name = fields[9] as String?;
  }

  @override
  void write(BinaryWriter writer, SetterBelow obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.items);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SetterBelowAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
