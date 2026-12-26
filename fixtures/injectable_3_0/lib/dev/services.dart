import 'package:injectable/injectable.dart';

@dev
@injectable
class OnlyDev {}

@prod
@injectable
class OnlyProd {
  OnlyProd(this.always);
  final Always always;
}

@Environment('x')
@prod
@injectable
class X {
  X(this.always);
  final Always always;
}

@injectable
class Always {}
