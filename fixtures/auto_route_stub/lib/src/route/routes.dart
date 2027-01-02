import 'package:flutter/widgets.dart';

abstract class AutoRouteWrapper {
  Widget wrappedRoute(Object context);
}

abstract class RootStackRouter {
  List<Object> get routes;
}
