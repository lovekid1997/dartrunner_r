/// Sealed classes as return types: a fake of a subclass, or a value of an enum.
library;

sealed class Plain {}

final class PlainFinal extends Plain {}

class PlainOpen extends Plain {}

sealed class OnlyEnum {}

enum OnlyEnumValue implements OnlyEnum { first, second }

sealed class ClassFirst {}

enum ClassFirstValue implements ClassFirst { value }

class ClassFirstOpen extends ClassFirst {}

sealed class Deep {}

sealed class Deeper extends Deep {}

class Deepest extends Deeper {}

sealed class Closed {}

final class ClosedFinal extends Closed {}

base class ClosedBase extends Closed {}

sealed class Mixed {}

mixin MixedPart implements Mixed {}

mixin MixedMore on MixedPart {}

class WithMixed with MixedPart, MixedMore {}

sealed class Constrained {}

mixin OnConstrained on Constrained {}

final class ConstrainedEnd extends Constrained with OnConstrained {}

enum ConstrainedValue with OnConstrained implements Constrained { value }

sealed class Picky {}

class _Hidden extends Picky {}

class GenericPick<T> extends Picky {}

class Chosen implements Picky {}

sealed class Typed<T> {}

class TypedInt extends Typed<int> {}

sealed class Empty {}

sealed class Text {
  @override
  String toString([Detail? detail]);
}

class Detail {}

class TextPlain extends Text {
  @override
  String toString([Detail? detail]) => '';
}
