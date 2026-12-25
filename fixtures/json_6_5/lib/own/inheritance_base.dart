abstract class Shape {
  String get shape;
}

class Root {
  int? first;
  Root({this.first});
}

class Base extends Root {
  final String id;
  String? get label => null;
  String? _secret;

  Base({required this.id, super.first});
}

mixin Mixed {
  int mixed = 0;
  int get mixedGetter => 1;
}
