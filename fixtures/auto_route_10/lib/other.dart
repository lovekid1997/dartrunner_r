import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

/// The same name of a route: the last one counts.
@RoutePage(name: 'HomeRoute')
class ZHomePage extends StatelessWidget {
  const ZHomePage({super.key, this.z});
  final int? z;
}
