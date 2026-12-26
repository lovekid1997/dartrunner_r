import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';

part 'parts.g.dart';
part 'parts_other.dart';

@riverpod
int inLibrary(Ref ref) => 1;

@riverpod
class InLibrary extends _$InLibrary {
  @override
  int build() => 1;
}
