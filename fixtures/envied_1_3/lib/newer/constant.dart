import 'package:envied/envied.dart';

part 'constant.g.dart';

class Own extends Envied {
  const Own() : super(path: 'assets/other.env', name: 'FromOwn');
}

const base = Envied(path: 'assets/base.env', name: 'FromBase');

@base
@Own()
@Envied(path: 'assets/child.env')
abstract interface class Mixed {
  @EnviedField()
  abstract final String text;
}

@base
abstract class Constant {
  @EnviedField()
  static const String text = '';
}
