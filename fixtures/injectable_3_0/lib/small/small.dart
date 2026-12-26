import 'package:injectable/injectable.dart';

@injectable
class Small {}

@lazySingleton
class Smaller {
  Smaller(this.small);
  final Small small;
}
