import 'package:freezed_annotation/freezed_annotation.dart';

part 'class_constants.freezed.dart';

const shadowed = JsonKey(name: 'library');

/// Annotations that are constants of the class itself.
@freezed
abstract class ClassConstants with _$ClassConstants {
  const factory ClassConstants({
    @key required int a,
    @shadowed required int b,
    @old int? c,
  }) = _ClassConstants;

  static const key = JsonKey(name: 'renamed');
  static const shadowed = JsonKey(name: 'class');
  static const old = Deprecated('old');
}
