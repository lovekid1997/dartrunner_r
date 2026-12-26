import 'package:injectable/injectable.dart';

import 'api.dart';

@injectable
class Private {
  Private._(this.api);
  Private.first(this.api);
  Private.second(this.api);
  final Api api;
}
