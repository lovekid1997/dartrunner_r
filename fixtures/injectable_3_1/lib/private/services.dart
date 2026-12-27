import 'package:injectable/injectable.dart';

import 'base.dart';

@injectable
class Own {
  Own({required this._dep, this._other});

  final Dep _dep;
  final Other? _other;
}

@lazySingleton
class Inherited extends Middle<int> {
  Inherited({required super._dep, super._other, required this._third});

  final Third _third;
}

@injectable
class Params {
  Params(this._dep, {@factoryParam required this._count, @Named('x') required this._third});

  final Dep _dep;
  final int _count;
  final Third _third;
}

@module
abstract class Registered {
  Dep get dep => Dep();
  Other get other => Other();
  Third get third => Third();
  @Named('x')
  Third get named => Third();
}
