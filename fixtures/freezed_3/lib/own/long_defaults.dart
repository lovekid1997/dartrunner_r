import 'package:freezed_annotation/freezed_annotation.dart';

part 'long_defaults.freezed.dart';

/// Default values that need several lines, with and without annotations.
@freezed
class LongDefaults with _$LongDefaults {
  const factory LongDefaults({
    @deprecated
    @Default(<String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'])
    List<String> named,
    @Deprecated('no')
    @Default(<String, int>{'aaaaaaaaaaaaaaaaaaaaaaaa': 1, 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb': 2})
    Map<String, int> map,
    @Default(<String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'])
    List<String> plain,
    @deprecated
    @JsonKey(name: 'a_very_long_name_for_the_key_of_this_field_in_the_json_object', includeIfNull: false)
    @Default(Duration(days: 1, hours: 2, minutes: 3, seconds: 4, milliseconds: 5, microseconds: 6))
    Duration both,
    @deprecated @Default('a string that is so long that it cannot stay on the line of its parameter') String text,
  }) = _LongDefaults;

  const factory LongDefaults.positional([
    @deprecated
    @Default(<String>['aaaaaaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'])
    List<String> named,
    @deprecated @Default(1) int short,
  ]) = _Positional;
}

@unfreezed
class LongMutable with _$LongMutable {
  factory LongMutable({
    @JsonKey(name: 'x')
    @Default(<int>[1111111111, 2222222222, 3333333333, 4444444444, 5555555555, 6666666666])
    List<int> list,
  }) = _LongMutable;
}
