import 'package:hive_ce/hive_ce.dart';

class Base<T> {
  Base(this.id, {this.name});

  @HiveField(0)
  T id;

  @HiveField(2)
  String? name;

  /// Not visible in another library.
  @HiveField(8)
  // ignore: unused_field
  int? _private;

  @HiveField(6)
  List<T>? items;
}
