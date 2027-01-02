import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../models/models.dart';

@RoutePage(deferredLoading: true)
class LazyPage extends StatelessWidget implements AutoRouteWrapper {
  const LazyPage({super.key});
  @override
  Widget wrappedRoute(Object context) => this;
}

@RoutePage()
class LazyArgsPage extends StatelessWidget {
  const LazyArgsPage({super.key, required this.user});
  final User user;
}
