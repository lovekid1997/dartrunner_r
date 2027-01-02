import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(generateForDir: ['lib/nothing'])
class EmptyRouter {}

/// Only the first one counts.
@AutoRouterConfig()
class SecondRouter {}
