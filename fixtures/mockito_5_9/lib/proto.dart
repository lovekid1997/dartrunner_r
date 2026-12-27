/// Classes that protoc would write: no fakes for them.
library;

import 'package:protobuf/protobuf.dart';

class Color extends ProtobufEnum {
  static const Color red = Color._(0, 'red');
  static const List<Color> values = [red];

  const Color._(super.value, super.name);
}

class Message extends GeneratedMessage {
  Message._();

  factory Message() => Message._();

  static final BuilderInfo _i = BuilderInfo('Message');

  @override
  BuilderInfo get info_ => _i;

  @override
  Message createEmptyInstance() => Message._();

  @override
  Message clone() => Message._();
}

/// Not a direct subclass of GeneratedMessage: gets a fake.
class Derived extends Message {
  Derived() : super._();
}
