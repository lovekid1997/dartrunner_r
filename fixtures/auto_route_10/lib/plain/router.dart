import 'package:auto_route/auto_route.dart';

/// No name is replaced, and no equality.
@AutoRouterConfig(replaceInRouteName: null, argsEquality: false, generateForDir: ['lib/pages', 'lib/functions', 'test'])
class PlainRouter extends RootStackRouter {
  @override
  List<Object> get routes => [];
}
