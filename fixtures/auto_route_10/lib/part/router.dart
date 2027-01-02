import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:collection/collection.dart';

import '../models/models.dart';

part 'router.gr.dart';

@AutoRouterConfig(generateForDir: ['lib/part'])
class PartRouter extends RootStackRouter {
  @override
  List<Object> get routes => [];
}

@RoutePage()
class PartPage extends StatelessWidget {
  const PartPage({super.key, this.users = const [], this.mode = Mode.dark, this.user = const User('x')});
  final List<User> users;
  final Mode mode;
  final User user;
}
