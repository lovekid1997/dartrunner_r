import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'class_constants.config.dart';

@InjectableInit(generateForDir: ['lib/class_constants'])
void configure() => GetIt.instance.init();

/// Annotations that are constants of the class itself.
@module
abstract class Names {
  static const first = Named('first');
  static const lazy = LazySingleton();

  @first
  String get a => 'a';

  @lazy
  Service service() => Service.other('');
}

class Service {
  Service.other(String a);
}

@injectable
class User {
  User(String a);

  @make
  factory User.create(@first String a) => User(a);

  static const first = Named('first');
  static const make = factoryMethod;
}
