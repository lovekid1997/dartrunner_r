import 'package:hive_ce/hive_ce.dart';

import 'converters.dart' as c;
import 'converters.dart' show PointConverter;
import 'model.dart';

part 'adapters.g.dart';

@GenerateAdapters(
  [AdapterSpec<Model>()],
  converters: [
    c.ColorConverter(offset: 2, mode: c.Mode.slow, mask: 1),
    PointConverter.named(c.Mode.fast),
    c.WrappedConverter(),
    c.PairConverter<int, String>(),
  ],
)
// ignore: unused_element
const _ = 0;
