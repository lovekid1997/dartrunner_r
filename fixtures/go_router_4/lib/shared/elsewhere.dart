import 'package:go_router/go_router.dart';

/// Its mixin is in the output of another library.
class ElsewhereRoute extends GoRouteData with $ElsewhereRoute {
  const ElsewhereRoute({required this.id, this.size = Size.extraLarge, this.$extra = 1});

  final String id;
  final Size size;
  final int $extra;
}

enum Size { small, extraLarge }

mixin $ElsewhereRoute on GoRouteData {}
