import 'package:injectable/injectable.dart';

@InjectableInit.microPackage(generateForDir: ['lib/micro'], usesConstructorCallback: true)
void configure() {}
