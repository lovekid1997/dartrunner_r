import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(replaceInRouteName: r'^[A-Z]([a-z]+)(Page|Screen),go$1', generateForDir: ['lib/many'])
class NamesRouter {}
