import 'package:injectable/injectable.dart';

@InjectableInit.microPackage(
  generateForDir: ['lib/small', 'lib/src/plain'],
  ignoreUnregisteredTypesInPackages: ['injectable_2_6_fixtures'],
)
void configure() {}
