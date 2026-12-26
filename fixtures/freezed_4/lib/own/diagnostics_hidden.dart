import 'package:flutter/foundation.dart' hide DiagnosticableTreeMixin;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'diagnostics_hidden.freezed.dart';

@freezed
class Hidden with _$Hidden {
  const factory Hidden(DiagnosticLevel level) = _Hidden;
}
