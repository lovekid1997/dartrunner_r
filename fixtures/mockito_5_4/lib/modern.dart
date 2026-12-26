typedef Point = ({int x, int y});

sealed class Tree {}

final class Leaf extends Tree {}

base class Based {}

interface class Plug {}

mixin class Both {
  int get both => 1;
}

abstract class Modern {
  Tree tree();
  Leaf leaf(Leaf? other);
  Based based();
  Plug plug();
  Both both();
  String text();
  Point point(Point from, (int, {String name}) other);
  (int,) single();
  (String, Future<Leaf>, {Tree tree, Point? point}) all(List<(int, int)> list);
  Future<(int, int)> later();
  (int, int)? maybe;
}
