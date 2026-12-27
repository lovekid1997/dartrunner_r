class Model {
  const Model([this.x = 0]);
  final int x;
  static const zero = Model();
}

enum Kind { a, b }

const int limit = 10;

typedef Callback = void Function(int);
typedef Pair<A> = (A, A);
