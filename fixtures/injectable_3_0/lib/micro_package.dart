import 'package:injectable/injectable.dart';

@InjectableInit.microPackage(
  generateForDir: ['lib/small', 'lib/src/plain'],
  ignoreUnregisteredTypesInPackages: ['injectable_3_0_fixtures'],
)
void configure() {}
