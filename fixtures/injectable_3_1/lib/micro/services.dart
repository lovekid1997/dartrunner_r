import 'package:injectable/injectable.dart';

@injectable
class Service {}

@singleton
class Single {
  Single(Service service);
}
