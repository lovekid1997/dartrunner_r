import 'package:envied/envied.dart';

part 'class_constants.g.dart';

/// Annotations that are constants of the class itself.
@Envied(path: 'fixture.env')
abstract class ClassConstants {
  static const field = EnviedField(varName: 'text');

  @field
  static const String a = _ClassConstants.a;
}
