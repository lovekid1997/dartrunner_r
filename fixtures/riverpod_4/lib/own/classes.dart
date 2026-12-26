import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';
import 'models.dart';

part 'classes.g.dart';

mixin Helper {
  void help() {}
}

abstract interface class Contract {}

@riverpod
class WithMembers extends _$WithMembers with Helper implements Contract {
  WithMembers() : _count = 0;
  WithMembers.other(int required) : _count = required;
  factory WithMembers.make() => WithMembers();

  int _count;
  static const limit = 3;
  late final String text = 'x';

  int get count => _count;
  set count(int value) => _count = value;

  @override
  int build() {
    ref.onDispose(() => _count++);
    return _count;
  }

  WithMembers operator +(int other) => this..count += other;
}

@riverpod
class OptionalConstructor extends _$OptionalConstructor {
  OptionalConstructor([this.a, int b = 1]);
  final int? a;

  @override
  int build(int x) => x;
}

@riverpod
final class FinalClass extends _$FinalClass {
  @override
  int build() => 1;
}

@riverpod
base class BaseClass extends _$BaseClass {
  @override
  int build() => 1;
}

@riverpod
class LegacyRef extends _$LegacyRef {
  @override
  FutureOr<void> build() {}
}

@riverpod
int refType(RefTypeRef ref) => 1;

@riverpod
int untypedRef(ref) => 1;

@riverpod
int dynamicRef(dynamic ref, int a) => 1;

class Plain {}

int plainFunction() => 1;

final plainProvider = Provider((ref) => 1);
