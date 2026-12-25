import 'package:envied/envied.dart';

part 'session_env.g.dart';

/// Obfuscated without a seed: the keys are new in every run.
@Envied(path: 'env/showcase.env', obfuscate: true)
abstract class SessionEnv {
  @EnviedField(varName: 'FAKE_API_KEY')
  static final String apiKey = _SessionEnv.apiKey;
  @EnviedField(varName: 'MAX_LOANS')
  static final int maxLoans = _SessionEnv.maxLoans;
  @EnviedField(varName: 'OPEN_SUNDAY')
  static final bool openSunday = _SessionEnv.openSunday;
}
