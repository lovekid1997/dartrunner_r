// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint, unused_element

part of 'defaults.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DefaultsAdapter extends TypeAdapter<Defaults> {
  @override
  final int typeId = 40;

  @override
  Defaults read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Defaults(
      first: fields[0] == null ? 5 : (fields[0] as num).toInt(),
      map: fields[1] == null
          ? {'a': 1, r'b$': null}
          : (fields[1] as Map).cast<String, int?>(),
      list: fields[2] == null ? [] : (fields[2] as List).cast<String>(),
    )
      ..strings = fields[3] == null
          ? ["it's", '"it\'s"', r'$x', '\n\$\x01', '\\']
          : (fields[3] as List?)?.cast<String>()
      ..none = fields[4] as String?
      ..one = fields[5] == null ? 1.0 : (fields[5] as num?)?.toDouble()
      ..large = fields[6] == null ? 1e+30 : (fields[6] as num?)?.toDouble()
      ..small = fields[7] == null ? 1.5e-9 : (fields[7] as num?)?.toDouble()
      ..zero = fields[8] == null ? -0.0 : (fields[8] as num?)?.toDouble()
      ..special = fields[9] == null
          ? [double.nan, double.infinity, double.negativeInfinity]
          : (fields[9] as List?)?.cast<double>()
      ..flag = fields[10] == null ? true : fields[10] as bool?
      ..set = fields[11] == null ? {1, 2} : (fields[11] as Set?)?.cast<int>()
      ..emptySet = fields[12] == null ? {} : (fields[12] as Set?)?.cast<int>()
      ..emptyMap =
          fields[13] == null ? {} : (fields[13] as Map?)?.cast<String, int>()
      ..constant = fields[14] == null ? 42 : (fields[14] as num?)?.toInt()
      ..negative = fields[15] == null ? -3 : (fields[15] as num?)?.toInt()
      ..integer = fields[16] == null ? 3 : (fields[16] as num?)?.toDouble();
  }

  @override
  void write(BinaryWriter writer, Defaults obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.first)
      ..writeByte(1)
      ..write(obj.map)
      ..writeByte(2)
      ..write(obj.list)
      ..writeByte(3)
      ..write(obj.strings)
      ..writeByte(4)
      ..write(obj.none)
      ..writeByte(5)
      ..write(obj.one)
      ..writeByte(6)
      ..write(obj.large)
      ..writeByte(7)
      ..write(obj.small)
      ..writeByte(8)
      ..write(obj.zero)
      ..writeByte(9)
      ..write(obj.special)
      ..writeByte(10)
      ..write(obj.flag)
      ..writeByte(11)
      ..write(obj.set)
      ..writeByte(12)
      ..write(obj.emptySet)
      ..writeByte(13)
      ..write(obj.emptyMap)
      ..writeByte(14)
      ..write(obj.constant)
      ..writeByte(15)
      ..write(obj.negative)
      ..writeByte(16)
      ..write(obj.integer);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DefaultsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ObjectsAdapter extends TypeAdapter<Objects> {
  @override
  final int typeId = 41;

  @override
  Objects read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Objects()
      ..color = fields[0] == null ? Color.green : fields[0] as Color?
      ..point = fields[1] == null ? const Point(1, 2) : fields[1] as Point?
      ..zero = fields[2] == null ? Point.zero : fields[2] as Point?
      ..named = fields[3] == null
          ? const Point.named(y: 1, x: 2)
          : fields[3] as Point?
      ..hidden = fields[4] == null ? Point._hidden : fields[4] as Point?
      ..tree = fields[5] == null
          ? const Tree(name: 'a', children: [
              const Tree(color: Color.red, at: const Point.named(y: 5, x: 6)),
              const Tree(at: const Point(3))
            ])
          : fields[5] as Tree?
      ..private = fields[6] == null ? top : fields[6] as Tree?
      ..function = fields[7] == null ? compute : fields[7] as int Function()?
      ..method =
          fields[8] == null ? Statics.compute : fields[8] as int Function()?
      ..colors = fields[9] == null
          ? {
              Color.red: [Color.green],
              Color.green: []
            }
          : (fields[9] as Map?)?.map((dynamic k, dynamic v) =>
              MapEntry(k as Color, (v as List).cast<Color>()))
      ..duration = fields[10] == null
          ? const Duration(seconds: 3)
          : fields[10] as Duration?
      ..bytes = fields[11] == null ? [1, 2] : fields[11] as Uint8List?
      ..noTime = fields[12] == null ? Duration.zero : fields[12] as Duration?;
  }

  @override
  void write(BinaryWriter writer, Objects obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.color)
      ..writeByte(1)
      ..write(obj.point)
      ..writeByte(2)
      ..write(obj.zero)
      ..writeByte(3)
      ..write(obj.named)
      ..writeByte(4)
      ..write(obj.hidden)
      ..writeByte(5)
      ..write(obj.tree)
      ..writeByte(6)
      ..write(obj.private)
      ..writeByte(7)
      ..write(obj.function)
      ..writeByte(8)
      ..write(obj.method)
      ..writeByte(9)
      ..write(obj.colors)
      ..writeByte(10)
      ..write(obj.duration)
      ..writeByte(11)
      ..write(obj.bytes)
      ..writeByte(12)
      ..write(obj.noTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
