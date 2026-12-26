import 'package:envied/envied.dart';

part 'secure.g.dart';

@Envied(path: 'assets/fixture.env', obfuscate: true)
abstract class Secure {
  @EnviedField()
  static final String text = _Secure.text;
  @EnviedField()
  static final int number = _Secure.number;
  @EnviedField()
  static final bool yes = _Secure.yes;
  @EnviedField(randomSeed: 1, varName: 'hash')
  static final String seeded = _Secure.seeded;
  @EnviedField()
  static final Uri link = _Secure.link;
}

@Envied(path: 'assets/other.env', obfuscate: true)
abstract class SecureToo {
  @EnviedField()
  static final String text = _SecureToo.text;
}
