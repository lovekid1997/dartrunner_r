import 'package:injectable/injectable.dart';

@InjectableInit(
  generateForDir: ['example/many'],
  allowMultipleRegistrations: true,
  asExtension: false,
  usesConstructorCallback: true,
)
void configure() {}
