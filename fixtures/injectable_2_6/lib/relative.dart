import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'src/micro.dart';

@InjectableInit(
  preferRelativeImports: true,
  asExtension: false,
  initializerName: r'$configure',
  usesConstructorCallback: true,
  includeMicroPackages: false,
  externalPackageModulesBefore: [ExternalModule(FirstModule)],
  externalPackageModulesAfter: [ExternalModule(SecondModule, scope: 'auth')],
)
void configure(GetIt getIt) {}
