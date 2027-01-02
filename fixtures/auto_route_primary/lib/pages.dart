import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

class Filter(final String name);

@RoutePage()
class const KeyPage({super.key}) extends StatelessWidget;

@RoutePage()
class const DetailsPage({
  super.key,
  @PathParam('id') required final int id,
  @queryParam final String? q,
  final Filter? filter,
  final List<int> numbers = const [],
}) extends StatelessWidget;

@RoutePage()
class PositionalPage(final int a, [final String b = 'x']) extends StatelessWidget;

/// The public name of a private named parameter.
@RoutePage()
class PrivatePage extends StatelessWidget {
  const PrivatePage({super.key, this._hidden, required this._needed, this._callback});
  final int? _hidden;
  final String _needed;
  final void Function()? _callback;
}
