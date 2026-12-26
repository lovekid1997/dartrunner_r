import 'package:json_annotation/json_annotation.dart';

part 'inherit.g.dart';

@JsonSerializable(createFactory: false, createToJson: false)
class NoCode {
  final int a;
  NoCode.make(this.a);
}

@JsonSerializable(createFactory: false, createToJson: false)
class Uses {
  final NoCode? a;
  Uses.make(this.a);
}
