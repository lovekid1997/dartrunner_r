import 'package:json_annotation/json_annotation.dart';

part 'hierarchy.g.dart';

abstract class Titled {
  @JsonKey(name: 'heading')
  String get title;
}

class Base {
  Base(this.title, this.count, this.size);

  @JsonKey(name: 'base_title')
  String title;

  @JsonKey(includeIfNull: false)
  num? count;

  int size;
}

@JsonSerializable()
class Page extends Base implements Titled {
  Page(super.title, int super.count, super.size);

  @override
  String get title => super.title;

  @override
  int? get count => super.count as int?;

  @override
  set size(int value) => super.size = value;

  @override
  int get hashCode => 1;

  @override
  Type get runtimeType => Page;
}

class Hashed {
  int hashCode = 0;
}

@JsonSerializable()
class Kept extends Hashed {
  Kept();

  @JsonKey(name: 'type')
  Type get runtimeType => Kept;
}
