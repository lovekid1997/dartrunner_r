abstract class Key {
  const Key.empty();
}

class ValueKey<T> extends Key {
  const ValueKey(this.value) : super.empty();
  final T value;
}

abstract class Widget {
  const Widget({this.key});
  final Key? key;
}

abstract class StatelessWidget extends Widget {
  const StatelessWidget({super.key});
}

typedef VoidCallback = void Function();
typedef ValueChanged<T> = void Function(T value);

enum TextDirection { rtl, ltr }
