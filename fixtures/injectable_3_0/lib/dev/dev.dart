import 'package:injectable/injectable.dart';

@InjectableInit(generateForDir: ['lib/dev'], generateForEnvironments: {dev, Environment('x')})
void configure() {}
