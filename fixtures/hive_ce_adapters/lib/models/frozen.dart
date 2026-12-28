import 'package:freezed_annotation/freezed_annotation.dart';

part 'frozen.freezed.dart';

@freezed
abstract class Frozen with _$Frozen {
  const factory Frozen({
    required int id,
    @Default(3) int count,
    @Default(<String>['a']) List<String> names,
    @Default(Level.high) Level level,
    String? note,
  }) = _Frozen;
}

enum Level { low, high }
