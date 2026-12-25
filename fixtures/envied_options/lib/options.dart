import 'package:envied/envied.dart';

part 'options.g.dart';

@Envied(path: 'a.env')
abstract class Options {
  @EnviedField()
  static const String text = _Options.text;
}
