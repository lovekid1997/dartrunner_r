// @dart=2.17
import 'package:hive/hive.dart';

part 'language.g.dart';

/// `isLibraryNNBD` compares the minor version alone.
@HiveType(typeId: 70)
class OldLanguage {
  @HiveField(0)
  List<List<int>>? a;
  @HiveField(1)
  Set<List<int>?>? b;
  @HiveField(2)
  Iterable<List<int>>? c;
}
