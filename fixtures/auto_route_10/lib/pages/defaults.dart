import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

@RoutePage()
class DefaultsPage extends StatelessWidget {
  const DefaultsPage({
    super.key,
    this.empty = const User('a', []),
    this.list = const [1, 2],
    this.nested = const [User('const')],
    this.ratio = -1.50,
    this.card = const Card(),
    this.direction = TextDirection.ltr,
    this.type = int,
    this.record = const (1, a: 'b'),
    this.double_ = 1e3,
    this.long = 'a' 'b',
    this.condition = 1 > 2 ? 'x' : "y",
  });
  final User empty;
  final List<int> list;
  final List<User> nested;
  final double ratio;
  final Card card;
  final TextDirection direction;
  final Type type;
  final (int, {String a}) record;
  final double double_;
  final String long;
  final String condition;
}

class BasePage extends StatelessWidget {
  const BasePage({super.key, this.inherited = 5, required this.needed, this.type});
  final int inherited;
  final String needed;
  final User? type;
}

@RoutePage()
class SuperPage extends BasePage {
  const SuperPage({super.key, super.inherited, required super.needed, super.type});
}

@RoutePage()
class CollectionsPage extends StatelessWidget {
  const CollectionsPage({this.a, this.b, this.c, this.d, this.e});
  final List<User>? a;
  final Set<List<Mode>>? b;
  final Map<String, User?>? c;
  final Iterable<dynamic>? d;
  final List? e;
}

@RoutePage()
class SameKeysPage extends StatelessWidget {
  const SameKeysPage({@PathParam('id') this.a, @PathParam('id') this.b, @QueryParam('it\'s') this.c});
  final String? a;
  final String? b;
  final String? c;
}

@RoutePage()
class ChildrenPage extends StatelessWidget {
  const ChildrenPage({@queryParam this.children = const ['a']});
  final List<String> children;
}

/// Another constructor does not count, and neither does a factory.
@RoutePage()
class FactoryPage extends StatelessWidget {
  const FactoryPage._(this.a);
  factory FactoryPage({int? a}) => FactoryPage._(a);
  final int? a;
}
