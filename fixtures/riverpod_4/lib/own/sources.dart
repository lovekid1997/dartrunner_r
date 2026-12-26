import 'package:riverpod_annotation/riverpod_annotation.dart' show ProviderFor;
import 'all.dart';
import 'dart:async' show FutureOr;

part 'sources.g.dart';

typedef Callback = void Function();

// The hash is that of the code as the analyzer writes it.

@riverpod
class Modifiers extends _$Modifiers {
  Modifiers([void this.first()?, @deprecated void this.second()]);

  void Function()? first;
  final Callback? second;
  covariant late int a;
  static final int b = 1;
  @deprecated
  covariant late final int? c;

  @override
  int build() => 0;
}

/**/
@riverpod
int empty(Ref ref) => 1;

@riverpod
Future<int> exported(Ref ref) async => 1;
