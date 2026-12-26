class Style {
  const Style({this.size = 1, this.name, this.next, this.weights = const []});
  const Style.big(this.size, {String? label})
      : name = label,
        next = null,
        weights = const [];
  const Style._hidden()
      : size = 9,
        name = null,
        next = null,
        weights = const [];
  const factory Style.other() = OtherStyle;
  final double size;
  final String? name;
  final Style? next;
  final List<int> weights;

  static const plain = Style();
  static const secret = Style._hidden();
}

class OtherStyle extends Style {
  const OtherStyle() : super(size: 2);
}

const top = Style(size: 7);
int defaultRandom(int max) => 0;

class Tools {
  static int pick(int max) => max;
}

abstract class Defaults {
  void a({Style style = const Style()});
  void b({Style style = const Style(size: 3, name: 'x')});
  void c({Style style = const Style(name: 'y', size: 3)});
  void d({Style style = const Style.big(4, label: 'z')});
  void e({Style style = Style.secret});
  void f({Style style = top});
  void g({Style style = const Style(next: Style(size: 5), weights: [1, 2])});
  void h({Style style = const Style.other()});
  void i([int Function(int) f = defaultRandom, int Function(int) g = Tools.pick]);
  void j({List<Style> list = const [Style(size: 8), Style.plain]});
  void k({Map<String, Object?> map = const {'a': 1, 'b': [true, null]}});
  void l({Set<String> set = const {'p', 'q'}, double d = 3});
  void m([String text = 'it is $defaultText\n', bool flag = !false]);
  void n({Duration a = Duration.zero, Duration b = const Duration(hours: 1)});
  void o({num x = 1e30, num y = 1.0e-9, int z = 0xFF});
}

const defaultText = 'fine';
