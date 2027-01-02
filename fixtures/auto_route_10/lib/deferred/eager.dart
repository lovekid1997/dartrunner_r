import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

@RoutePage(deferredLoading: false)
class EagerPage extends StatelessWidget {
  const EagerPage({super.key});
}

@RoutePage()
class UndecidedPage extends StatelessWidget {
  const UndecidedPage({super.key, this.a});
  final int? a;
}
