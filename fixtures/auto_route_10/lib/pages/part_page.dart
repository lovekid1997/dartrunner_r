import 'package:auto_route/auto_route.dart' as r;
import 'package:auto_route/auto_route.dart' show RoutePage;
import 'package:flutter/widgets.dart';

part 'part_page_part.dart';

/// With a prefix, the original does not see an annotation. But one in the same
/// library without a prefix is enough for all.
@r.RoutePage()
class PrefixedPage extends StatelessWidget {
  const PrefixedPage({super.key});
}
