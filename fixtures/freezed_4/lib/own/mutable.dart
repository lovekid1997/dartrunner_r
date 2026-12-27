import 'package:freezed_annotation/freezed_annotation.dart';

part 'mutable.freezed.dart';

@unfreezed
class Mutable with _$Mutable {
  Mutable({required this.a, this.b});
  @override
  int a;
  @override
  String? b;
}
