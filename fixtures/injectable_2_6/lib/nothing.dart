import 'package:injectable/injectable.dart';

@InjectableInit(generateForDir: ['lib/nowhere'], includeMicroPackages: false)
void configure() {}
