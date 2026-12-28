// GENERATED CODE - DO NOT MODIFY BY HAND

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
      fields[0] as int,
      own: fields[1] as int,
    )
      ..middle = fields[3] as String
      ..name = fields[2] as String?
      ..items = (fields[6] as List?)?.cast<T>()
      ..m1 = fields[20] as int
      ..both = fields[23] as int
      ..m2 = fields[22] as int?;
  }

  @override
  void write(BinaryWriter writer, Child obj) {
    writer
      ..writeByte(9)
      ..writeByte(1)
      ..write(obj.own)
      ..writeByte(32)
      ..write(obj.another)
      ..writeByte(3)
      ..write(obj.middle)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(6)
      ..write(obj.items)
      ..writeByte(20)
      ..write(obj.m1)
      ..writeByte(23)
      ..write(obj.both)
      ..writeByte(22)
      ..write(obj.m2);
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
      fields[0] as int,
    )
      ..middle = fields[3] as String
      ..overridden = fields[4] as int
      ..name = fields[2] as String?
      ..items = (fields[6] as List?)?.cast<T>()
      ..m1 = fields[20] as int
      ..both = fields[21] as int;
  }

  @override
  void write(BinaryWriter writer, Application obj) {
    writer
      ..writeByte(7)
      ..writeByte(3)
      ..write(obj.middle)
      ..writeByte(4)
      ..write(obj.overridden)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.name)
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
      ..name = fields[9] as String?
      ..items = (fields[6] as List?)?.cast<T>();
  }

  @override
  void write(BinaryWriter writer, SetterBelow obj) {
    writer
      ..writeByte(3)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(0)
      ..write(obj.id)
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
