// A protobuf message and enum, written by hand.

import 'package:protobuf/protobuf.dart';

class Note extends GeneratedMessage {
  Note._();
  factory Note() => create();

  static Note create() => Note._();
  static Note getDefault() => _default ??= create();
  static Note? _default;
  static Note fromBuffer(List<int> data) => create()..mergeFromBuffer(data);
  static final BuilderInfo _info =
      BuilderInfo('Note', createEmptyInstance: create)
        ..hasRequiredFields = false;

  @override
  BuilderInfo get info_ => _info;

  @override
  Note createEmptyInstance() => create();

  @override
  Note clone() => Note()..mergeFromMessage(this);
}

class Level extends ProtobufEnum {
  const Level._(super.value, super.name);

  static const Level low = Level._(0, 'low');
}
