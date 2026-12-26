import 'package:injectable/injectable.dart';

@InjectableInit(
  generateForDir: ['lib/cache', 'lib/small'],
  generateAccessors: true,
  asExtension: false,
  preferRelativeImports: true,
)
void configure() {}
