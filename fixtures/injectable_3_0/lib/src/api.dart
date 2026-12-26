import 'package:injectable/injectable.dart';

part 'api_part.dart';

@lazySingleton
class Api {
  const Api();
  Api.other();
}

@Order(-2)
@injectable
class Hidden {
  Hidden(this.api);
  final Api api;
}
