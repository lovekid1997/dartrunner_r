import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});
}

@RoutePage()
class NoConstPage extends StatelessWidget {
  NoConstPage({super.key});
}

@RoutePage()
class NoKeyPage extends StatelessWidget {
  const NoKeyPage();
}

@RoutePage()
class OldKeyScreen extends StatelessWidget {
  const OldKeyScreen({Key? key}) : super(key: key);
}

@RoutePage(name: 'customName')
class NamedPage extends StatelessWidget {
  const NamedPage({super.key});
}

@RoutePage()
class ImplicitPage extends StatelessWidget {}

@RoutePage()
class WrappedPage extends StatelessWidget implements AutoRouteWrapper {
  const WrappedPage({super.key});
  @override
  Widget wrappedRoute(Object context) => this;
}

@RoutePage()
class WrappedArgsPage extends StatelessWidget implements AutoRouteWrapper {
  const WrappedArgsPage({super.key, required this.id});
  final int id;
  @override
  Widget wrappedRoute(Object context) => this;
}

@RoutePage(name: 'GenericRoute')
class GenericPage<T extends Object> extends StatelessWidget {
  const GenericPage({super.key, this.value, this.all});
  final T? value;
  final List<T>? all;
}

@RoutePage()
class $DollarPage extends StatelessWidget {
  const $DollarPage({super.key});
}

@RoutePage()
class TabsView extends StatelessWidget {
  const TabsView({super.key});
}

@RoutePage()
class _PrivatePage extends StatelessWidget {
  // ignore: unused_element
  const _PrivatePage({super.key});
}
