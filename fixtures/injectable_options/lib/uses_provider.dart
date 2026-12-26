import 'package:injectable/injectable.dart';

import 'provider.dart';

@injectable
class UsesProvider {
  final Object provider = textProvider;
}
