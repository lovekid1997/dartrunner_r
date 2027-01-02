import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(
  generateForDir: ['lib/pages', 'lib/other'],
)
class AppRouter extends RootStackRouter {
  @override
  List<Object> get routes => [];
}
