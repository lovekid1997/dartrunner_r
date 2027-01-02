import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';
import 'services.dart';

@module
abstract class Externals {
  @Named('n')
  Empty get named => Empty();
  @preResolve
  Future<Config> config(Empty empty) async => Config('a');
  Parameters2 get p;
}

class Parameters2(final Config config);

@InjectableInit()
Future<void> configure() => GetIt.I.init();
