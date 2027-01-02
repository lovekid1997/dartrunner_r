import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import 'helper.dart';

@RoutePage()
class TestPage extends StatelessWidget {
  const TestPage({super.key, this.helper});
  final Helper? helper;
}
