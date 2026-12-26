import 'dart:async';

import 'package:injectable/injectable.dart';

class FirstModule extends MicroPackageModule {
  @override
  FutureOr<void> init(GetItHelper gh) {}
}

class SecondModule extends MicroPackageModule {
  @override
  FutureOr<void> init(GetItHelper gh) {}
}
