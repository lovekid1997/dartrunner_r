import 'package:flutter/material.dart';

class User {
  const User(this.name, [this.tags = const []]);
  static const nobody = User('nobody');
  final String name;
  final List<String> tags;
}

class Box<T> {
  const Box(this.value);
  final T value;
}

enum Mode { light, dark }

typedef OnUser = void Function(User user);
typedef Maker<T> = T Function(String name);
typedef Users = List<User>;
typedef Pair<A, B> = (A, B);

class Hidden {}

class Themed extends Card {}
