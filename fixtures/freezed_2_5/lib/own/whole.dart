import 'package:freezed_annotation/freezed_annotation.dart';

part 'whole_part.dart';
part 'whole.freezed.dart';

@freezed
class Whole with _$Whole {
  const factory Whole(int id) = _Whole;
}
