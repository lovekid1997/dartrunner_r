class Dep {}

class Other {}

class Third {}

class Base<T> {
  Base({required this._dep, this._other});

  final Dep _dep;
  final Other? _other;
}

class Middle<T> extends Base<T> {
  Middle({required super._dep, super._other});
}
