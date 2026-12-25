import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'diagnostics.freezed.dart';

@freezed
class Diagnosed with _$Diagnosed {
  const factory Diagnosed.one(int a, {String? b}) = _One;
  const factory Diagnosed.none() = _None;
}
