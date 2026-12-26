/// Extension types, JS types and the types of fixnum.
library;

import 'dart:js_interop';

import 'package:fixnum/fixnum.dart';

extension type Meters(int value) {}

extension type Label(String text) {}

extension type Wrapped(Meters meters) {}

extension type Window(JSObject object) implements JSObject {}

extension type Frame(Window window) {}

class Measures {
  Meters get distance => Meters(0);
  Label label(Meters at) => Label('');
  Wrapped get wrapped => Wrapped(Meters(0));
  Future<Meters> later() async => Meters(0);
  Meters Function() get maker => () => Meters(0);
  (Meters, Label) pair() => (Meters(0), Label(''));
  List<Meters> get all => [];
}

class Scripting {
  JSString get text => ''.toJS;
  JSObject get object => throw '';
  Window get window => throw '';
  Frame frame() => throw '';
  Future<JSNumber> number() => throw '';
}

class Numbers {
  Int32 get small => Int32.ZERO;
  Int64 large(Int64 a) => a;
  Future<Int64> later() async => a;
  Map<Int32, Int64> get map => {};
  IntX get abstract => Int32.ZERO;

  static final Int64 a = Int64.ZERO;
}
