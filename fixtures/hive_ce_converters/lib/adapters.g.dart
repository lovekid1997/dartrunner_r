// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class ModelAdapter extends TypeAdapter<Model> {
  @override
  final typeId = 0;

  @override
  Model read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0,
        field1,
        field2,
        field3,
        field4,
        field5,
        field6,
        field7,
        field8,
        field9,
        field10,
        field11,
        field12,
        field13;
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
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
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
        default:
          reader.read();
      }
    }
    return Model(
        color: const c.ColorConverter(
          mask: 1,
          mode: c.Mode.slow,
          offset: 2,
        ).fromHive((field0 as num).toInt()),
        maybe: switch (field1) {
          null => null,
          final v => const c.ColorConverter(
            mask: 1,
            mode: c.Mode.slow,
            offset: 2,
          ).fromHive((v as num).toInt()),
        },
        colors: field2 == null
            ? const []
            : (field2 as List)
                  .map(
                    (e) => const c.ColorConverter(
                      mask: 1,
                      mode: c.Mode.slow,
                      offset: 2,
                    ).fromHive((e as num).toInt()),
                  )
                  .toList(),
        set: field3 == null
            ? const {}
            : (field3 as Set)
                  .map(
                    (e) => switch (e) {
                      null => null,
                      final v => const c.ColorConverter(
                        mask: 1,
                        mode: c.Mode.slow,
                        offset: 2,
                      ).fromHive((v as num).toInt()),
                    },
                  )
                  .toSet(),
        map: (field4 as Map?)?.map(
          (k, v) => MapEntry(
            k as String,
            (v as List)
                .map(
                  (e) => const c.ColorConverter(
                    mask: 1,
                    mode: c.Mode.slow,
                    offset: 2,
                  ).fromHive((e as num).toInt()),
                )
                .toList(),
          ),
        ),
        keys: field5 == null
            ? const {}
            : (field5 as Map).map(
                (k, v) => MapEntry(
                  const c.ColorConverter(
                    mask: 1,
                    mode: c.Mode.slow,
                    offset: 2,
                  ).fromHive((k as num).toInt()),
                  (v as num).toInt(),
                ),
              ),
      )
      ..lazy = (field6 as List?)
          ?.map(
            (e) => const c.ColorConverter(
              mask: 1,
              mode: c.Mode.slow,
              offset: 2,
            ).fromHive((e as num).toInt()),
          )
          .toList()
      ..point = switch (field7) {
        null => null,
        final v => const PointConverter.named(c.Mode.fast).fromHive(
          (v as Map).map(
            (k, v) => MapEntry(
              k as String,
              const c.ColorConverter(
                mask: 1,
                mode: c.Mode.slow,
                offset: 2,
              ).fromHive((v as num).toInt()),
            ),
          ),
        ),
      }
      ..plain = (field8 as List).map((e) => (e as List).cast<int>()).toList()
      ..wrapped = switch (field9) {
        null => null,
        final v => const c.WrappedConverter<c.Color>().fromHive(
          (v as List)
              .map(
                (e) => const c.ColorConverter(
                  mask: 1,
                  mode: c.Mode.slow,
                  offset: 2,
                ).fromHive((e as num).toInt()),
              )
              .toList(),
        ),
      }
      ..numbers = const c.WrappedConverter<int>().fromHive(
        (field10 as List).cast<int>(),
      )
      ..pair = switch (field11) {
        null => null,
        final v => const c.PairConverter<int, String>().fromHive(
          (v as List).cast<Object>(),
        ),
      }
      ..otherPair = field12 as c.Pair<int, int>?
      ..functions = (field13 as Map).map(
        (k, v) => MapEntry(
          (k as num).toInt(),
          const c.WrappedConverter<double? Function()>().fromHive(
            (v as List).cast<double? Function()>(),
          ),
        ),
      );
  }

  @override
  void write(BinaryWriter writer, Model obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(
        const c.ColorConverter(
          mask: 1,
          mode: c.Mode.slow,
          offset: 2,
        ).toHive(obj.color),
      )
      ..writeByte(1)
      ..write(switch (obj.maybe) {
        null => null,
        final v => const c.ColorConverter(
          mask: 1,
          mode: c.Mode.slow,
          offset: 2,
        ).toHive(v),
      })
      ..writeByte(2)
      ..write(
        obj.colors
            .map(
              (e) => const c.ColorConverter(
                mask: 1,
                mode: c.Mode.slow,
                offset: 2,
              ).toHive(e),
            )
            .toList(),
      )
      ..writeByte(3)
      ..write(
        obj.set
            .map(
              (e) => switch (e) {
                null => null,
                final v => const c.ColorConverter(
                  mask: 1,
                  mode: c.Mode.slow,
                  offset: 2,
                ).toHive(v),
              },
            )
            .toSet(),
      )
      ..writeByte(4)
      ..write(
        obj.map?.map(
          (k, v) => MapEntry(
            k,
            v
                .map(
                  (e) => const c.ColorConverter(
                    mask: 1,
                    mode: c.Mode.slow,
                    offset: 2,
                  ).toHive(e),
                )
                .toList(),
          ),
        ),
      )
      ..writeByte(5)
      ..write(
        obj.keys.map(
          (k, v) => MapEntry(
            const c.ColorConverter(
              mask: 1,
              mode: c.Mode.slow,
              offset: 2,
            ).toHive(k),
            v,
          ),
        ),
      )
      ..writeByte(6)
      ..write(
        obj.lazy
            ?.map(
              (e) => const c.ColorConverter(
                mask: 1,
                mode: c.Mode.slow,
                offset: 2,
              ).toHive(e),
            )
            .toList(),
      )
      ..writeByte(7)
      ..write(switch (obj.point) {
        null => null,
        final v =>
          const PointConverter.named(c.Mode.fast)
              .toHive(v)
              .map(
                (k, v) => MapEntry(
                  k,
                  const c.ColorConverter(
                    mask: 1,
                    mode: c.Mode.slow,
                    offset: 2,
                  ).toHive(v),
                ),
              ),
      })
      ..writeByte(8)
      ..write(obj.plain)
      ..writeByte(9)
      ..write(switch (obj.wrapped) {
        null => null,
        final v =>
          const c.WrappedConverter<c.Color>()
              .toHive(v)
              .map(
                (e) => const c.ColorConverter(
                  mask: 1,
                  mode: c.Mode.slow,
                  offset: 2,
                ).toHive(e),
              )
              .toList(),
      })
      ..writeByte(10)
      ..write(const c.WrappedConverter<int>().toHive(obj.numbers))
      ..writeByte(11)
      ..write(switch (obj.pair) {
        null => null,
        final v => const c.PairConverter<int, String>().toHive(v),
      })
      ..writeByte(12)
      ..write(obj.otherPair)
      ..writeByte(13)
      ..write(
        obj.functions.map(
          (k, v) => MapEntry(
            k,
            const c.WrappedConverter<double? Function()>().toHive(v),
          ),
        ),
      );
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
