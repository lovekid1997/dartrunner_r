import 'package:envied/envied.dart';

part 'options.g.dart';

@Envied(path: 'config/a.env')
abstract class ByPath {
  @EnviedField()
  static const String text = _ByPath.text;
}

@Envied(path: 'config/a.env', name: 'ByName', inheritFrom: ['config/a.env'])
abstract class Name {
  @EnviedField()
  static const String text = _ByName.text;
}

@Envied(path: 'config/other.env', name: 'Empty')
abstract class All {
  @EnviedField()
  static const String text = _Empty.text;
}

@Envied(path: 'config/a.env', name: 'Two')
@Envied(path: 'config/other.env', name: 'Three')
abstract interface class Several {
  @EnviedField()
  abstract final String text;
}
