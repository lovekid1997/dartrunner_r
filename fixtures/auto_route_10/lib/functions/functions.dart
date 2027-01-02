import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../models/models.dart';

/// With equality, the original writes code for it that does not parse.
@RoutePage()
class FunctionsPage extends StatelessWidget {
  const FunctionsPage(this.one, {this.nested, this.named, this.short, int old(String a)?});
  final void Function(int) one;
  final void Function(void Function(User) inner)? nested;
  final void Function({int? a})? named;
  final int Function([int])? short;
}
