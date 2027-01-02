import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

@RoutePage()
class FirstPage extends StatelessWidget {
  const FirstPage({super.key, required this.onPressedWithALongName, required this.anotherQuiteLongName, this.mixed});
  final void Function(String value)? onPressedWithALongName;
  final String anotherQuiteLongName;
  final void Function({int? a, required int b, String? c, required String d})? mixed;
}

@RoutePage()
class SecondPage extends StatelessWidget {
  const SecondPage({super.key, this.children = const [], this.names = const {'a'}, this.snake_case, this.onTap});
  final List<Widget> children;
  final Set<String> names;
  final int? snake_case;
  final void Function()? onTap;
}
