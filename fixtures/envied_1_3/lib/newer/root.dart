import 'package:envied/envied.dart';

part 'root.g.dart';

@Envied(path: 'root.env')
abstract class Root {
  @EnviedField(defaultValue: 'the default')
  static const String text = _Root.text;
}
