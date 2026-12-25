import 'package:envied/envied.dart';

part 'shop_env.g.dart';

enum Theme { green, amber }

@Envied(path: 'env/showcase.env', useConstantCase: true)
abstract class ShopEnv {
  @EnviedField()
  static const String shopName = _ShopEnv.shopName;
  @EnviedField()
  static final Uri shopUrl = _ShopEnv.shopUrl;
  @EnviedField()
  static final DateTime opened = _ShopEnv.opened;
  @EnviedField()
  static final Theme theme = _ShopEnv.theme;
  @EnviedField()
  static const int maxLoans = _ShopEnv.maxLoans;
  @EnviedField()
  static const double taxRate = _ShopEnv.taxRate;
  @EnviedField()
  static const bool openSunday = _ShopEnv.openSunday;
  @EnviedField()
  static const String motto = _ShopEnv.motto;
  @EnviedField(rawString: true, interpolate: false)
  static const String priceLabel = _ShopEnv.priceLabel;
  @EnviedField(optional: true)
  static const String? missing = _ShopEnv.missing;
  @EnviedField(defaultValue: 3)
  static const int shelves = _ShopEnv.shelves;
}

/// Obfuscated with a seed: the output is the same in every run.
@Envied(path: 'env/showcase.env', obfuscate: true, randomSeed: 7)
abstract class ShopSeeded {
  @EnviedField(varName: 'FAKE_API_KEY')
  static final String apiKey = _ShopSeeded.apiKey;
  @EnviedField(varName: 'MAX_LOANS')
  static final int maxLoans = _ShopSeeded.maxLoans;
}
