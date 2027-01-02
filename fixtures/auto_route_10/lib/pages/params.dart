import 'dart:async';
import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../models/barrel.dart';
import '../models/models.dart' as m;

@RoutePage()
class DetailsPage extends StatelessWidget {
  const DetailsPage(
    this.first,
    this.second, {
    super.key,
    required this.user,
    this.mode = Mode.light,
    this.users = const [],
    this.map = const {},
    this.set = const <int>{},
    this.nobody = m.User.nobody,
    this.made = const User('a'),
    this.tagged = const User('a', ['b']),
    this.count = 1 + 2,
    this.text = 'it\'s "x" \$a',
    this.children,
    this.each,
    this.box,
  });
  final int first;
  final String? second;
  final User user;
  final Mode mode;
  final List<User> users;
  final Map<String, List<int?>> map;
  final Set<int> set;
  final User nobody;
  final User made;
  final User tagged;
  final int count;
  final String text;
  final List<Widget>? children;
  final Iterable<Box<User?>>? each;
  final Box<Map<String, Box<dynamic>>>? box;
}

@RoutePage()
class OptionalPage extends StatelessWidget {
  const OptionalPage([this.a = 3, this.b]);
  final int a;
  final Box<int>? b;
}

@RoutePage()
class TypesPage extends StatelessWidget {
  const TypesPage({
    required this.onTap,
    required this.build,
    this.changed,
    this.future,
    this.stream,
    this.bytes,
    this.anything,
    this.object,
    this.onUser,
    this.maker,
    this.users,
    this.pair,
    this.record,
    this.single,
    this.hidden,
    this.functions,
    this.records,
    this.card,
    this.callback,
  });
  final void Function() onTap;
  final Widget Function(User user, [int? a, String? b]) build;
  final Future<void> Function({required int a, Box<User>? box, required String b})? changed;
  final Future<void>? future;
  final StreamController<User>? stream;
  final Uint8List? bytes;
  final dynamic anything;
  final Object? object;
  final m.OnUser? onUser;
  final Maker<User>? maker;
  final m.Users? users;
  final m.Pair<int, User>? pair;
  final (int, User?, {String name, List<User> all})? record;
  final (int,)? single;
  final m.Hidden? hidden;
  final List<void Function()>? functions;
  final List<(int, String)>? records;
  final Card? card;
  final VoidCallback? callback;
}
