import 'package:injectable/injectable.dart';

@InjectableInit(generateForDir: ['example/many'], allowMultipleRegistrations: true)
void configure() {}

abstract class Plugin {}

@Injectable(as: Plugin)
class A implements Plugin {}

@Injectable(as: Plugin)
class B implements Plugin {
  B(this.c);
  final C c;
}

@dev
@injectable
class C {}
