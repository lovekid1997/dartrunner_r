// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class PersonAdapter extends TypeAdapter<Person> {
  @override
  final typeId = 1;

  @override
  Person read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0,
        field5,
        field7,
        field8,
        field9,
        field10,
        field11,
        field12,
        field13,
        field14,
        field15,
        field16,
        field17;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 5:
          field5 = reader.read();
        case 7:
          field7 = reader.read();
        case 8:
          field8 = reader.read();
        case 9:
          field9 = reader.read();
        case 10:
          field10 = reader.read();
        case 11:
          field11 = reader.read();
        case 12:
          field12 = reader.read();
        case 13:
          field13 = reader.read();
        case 14:
          field14 = reader.read();
        case 15:
          field15 = reader.read();
        case 16:
          field16 = reader.read();
        case 17:
          field17 = reader.read();
        default:
          reader.read();
      }
    }
    return Person(
        age: (field0 as num).toInt(),
        email: field8 == null ? 'none' : field8 as String,
        computed: (field7 as num?)?.toInt(),
      )
      ..name = field5 as String?
      ..friends = (field9 as List?)?.cast<Person>()
      ..nick = field10 == null ? 'annotated' : field10 as String
      ..once = field11 as DateTime
      ..written = (field12 as num).toDouble()
      ..status = field13 as Status
      ..onlySetter = (field14 as num).toInt()
      ..alive = field15 as bool
      ..legs = (field16 as num).toInt()
      ..tags = (field17 as Map).map(
        (dynamic k, dynamic v) =>
            MapEntry(k as String, (v as List).cast<int>()),
      );
  }

  @override
  void write(BinaryWriter writer, Person obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.age)
      ..writeByte(5)
      ..write(obj.name)
      ..writeByte(7)
      ..write(obj.computed)
      ..writeByte(8)
      ..write(obj.email)
      ..writeByte(9)
      ..write(obj.friends)
      ..writeByte(10)
      ..write(obj.nick)
      ..writeByte(11)
      ..write(obj.once)
      ..writeByte(12)
      ..write(obj.written)
      ..writeByte(13)
      ..write(obj.status)
      ..writeByte(15)
      ..write(obj.alive)
      ..writeByte(16)
      ..write(obj.legs)
      ..writeByte(17)
      ..write(obj.tags);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GenericAdapter extends TypeAdapter<Generic> {
  @override
  final typeId = 4;

  @override
  Generic read(BinaryReader reader) {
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
    return Generic(field0 as T, (field1 as List?)?.cast<T?>())
      ..other = field2 as g.Generic<int>?;
  }

  @override
  void write(BinaryWriter writer, Generic obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.value)
      ..writeByte(1)
      ..write(obj.items)
      ..writeByte(2)
      ..write(obj.other);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenericAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StatusAdapter extends TypeAdapter<Status> {
  @override
  final typeId = 9;

  @override
  Status read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 3:
        return Status.active;
      case 4:
        return Status.waiting;
      case 5:
        return Status.done;
      case 6:
        return Status.first;
      default:
        return Status.active;
    }
  }

  @override
  void write(BinaryWriter writer, Status obj) {
    switch (obj) {
      case Status.active:
        writer.writeByte(3);
      case Status.waiting:
        writer.writeByte(4);
      case Status.done:
        writer.writeByte(5);
      case Status.first:
        writer.writeByte(6);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AddedAdapter extends TypeAdapter<Added> {
  @override
  final typeId = 12;

  @override
  Added read(BinaryReader reader) {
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
    return Added((field0 as num).toInt(), a: (field1 as Set?)?.cast<int>())
      ..m = (field2 as num).toInt();
  }

  @override
  void write(BinaryWriter writer, Added obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.z)
      ..writeByte(1)
      ..write(obj.a)
      ..writeByte(2)
      ..write(obj.m);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddedAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FrozenAdapter extends TypeAdapter<Frozen> {
  @override
  final typeId = 13;

  @override
  Frozen read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3, field4;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        default:
          reader.read();
      }
    }
    return Frozen(
      id: (field0 as num).toInt(),
      count: field1 == null ? 3 : (field1 as num).toInt(),
      names: field2 == null ? ['a'] : (field2 as List).cast<String>(),
      level: field3 == null ? Level.high : field3 as Level,
      note: field4 as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Frozen obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.count)
      ..writeByte(2)
      ..write(obj.names)
      ..writeByte(3)
      ..write(obj.level)
      ..writeByte(4)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FrozenAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EmptyAdapter extends TypeAdapter<Empty> {
  @override
  final typeId = 14;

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

class LocalAdapter extends TypeAdapter<Local> {
  @override
  final typeId = 15;

  @override
  Local read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        default:
          reader.read();
      }
    }
    return Local((field0 as num).toInt(), field1 as Person)
      .._hidden = field2 as String?
      ..c = field3 as String?;
  }

  @override
  void write(BinaryWriter writer, Local obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.b)
      ..writeByte(1)
      ..write(obj.a)
      ..writeByte(2)
      ..write(obj._hidden)
      ..writeByte(3)
      ..write(obj.c);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
