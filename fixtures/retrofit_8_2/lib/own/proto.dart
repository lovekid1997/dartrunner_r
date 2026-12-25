import 'package:protobuf/protobuf.dart';

/// Only the names matter: the code is never compiled.
class Note extends GeneratedMessage {
  static Note fromBuffer(List<int> data) => Note();
}

class Jsonful extends GeneratedMessage {
  Map<String, dynamic> toJson() => {};
}

class Level extends ProtobufEnum {
  const Level._(super.value, super.name);
  static const Level low = Level._(0, 'low');
}
