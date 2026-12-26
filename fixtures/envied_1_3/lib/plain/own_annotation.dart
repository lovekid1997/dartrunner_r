import 'package:envied/envied.dart';

part 'own_annotation.g.dart';

class MyEnvied extends Envied {
  const MyEnvied() : super(path: 'assets/fixture.env');
}

@MyEnvied()
abstract class Sub {
  @EnviedField(varName: 'text')
  static const String a = '';
}
