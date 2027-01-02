import 'package:auto_route/auto_route.dart' as r;
import 'package:flutter/widgets.dart';

// Not @RoutePage(), so there is no route.
@r.RoutePage()
class UnseenPage extends StatelessWidget {
  const UnseenPage({super.key});
}

@r.routePage
class ConstantPage extends StatelessWidget {
  const ConstantPage({super.key});
}
