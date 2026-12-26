import 'dart:io';

import 'package:injectable/injectable.dart';

import 'api.dart';
import 'services.dart';

class Client {
  Client(this.api, {required this.service});
  final Api api;
  final Service service;
}

class Other {}

class Impl extends Other {
  Impl(this.client);
  final Client client;
}

class ImplAsync {
  ImplAsync._();
  @factoryMethod
  static Future<ImplAsync> create(LateThing thing) async => ImplAsync._();
}

@module
abstract class RegisterModule {
  @lazySingleton
  Client get client;

  @Named('base')
  String get base => 'x';

  @Named('second')
  @prod
  String second(Api api, @factoryParam int? id) => 'y';

  @preResolve
  Future<Directory> get folder async => Directory.current;

  @Injectable(as: Other)
  Impl get impl;

  ImplAsync method();

  @singleton
  HttpClient http(Api api, {required Hidden hidden}) => HttpClient();

  @Singleton(dispose: closeFile)
  File file() => File('a');

  Map<String, List<Api?>> get map => {};

  Object? _private() => null;
}

void closeFile(File file) {}

@module
abstract class SimpleModule {
  Duration get duration => Duration.zero;
}

@module
abstract class FieldModule {
  Symbol get late => #late;
  final Stopwatch first = Stopwatch();
}

@module
abstract class SetterModule {
  @lazySingleton
  final StringBuffer second = StringBuffer();
  set ignored(int value) {}
  Runes get third => Runes('');
  RegExp get fourth => RegExp('');
}
