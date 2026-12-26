import 'package:meta/meta.dart' as meta;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'models.dart';

part 'annotated.g.dart';

class Info {
  const Info(this.text, {this.model = const Model(1), this.kinds = const {}, this.type});
  const Info.named({this.text = '', this.model = Model.zero, this.kinds = const {Kind.a}, this.type});
  static const empty = Info('');
  final String text;
  final Model model;
  final Set<Kind> kinds;
  final Type? type;
}

const info = Info('top level');
const _private = 'private';

Duration? retry(int count, Object error) => null;

/// All kinds of annotations.
@Deprecated('old')
@riverpod
@info
@Info('a \' b', kinds: {Kind.a, Kind.b}, model: Model(2))
@Info.named(type: List<int>)
@Info.empty
@meta.experimental
@deprecated
int everything(Ref ref) => 1;

@meta.doNotStore
@Riverpod(name: 'customName', retry: retry)
Future<int> custom(Ref ref, @meta.visibleForTesting int a, {@Deprecated('x') @info int? b}) async => 1;

@Riverpod(keepAlive: true, retry: retry, name: r'my$Name')
@Info(_private)
class CustomNotifier extends _$CustomNotifier {
  @override
  int build() => 1;
}

@riverpod
@Info('family')
class MyNotifierNotifier extends _$MyNotifierNotifier {
  @override
  void build(int a) {}
}

@riverpod
class Nothing extends _$Nothing {
  @override
  void build() {}
}

@riverpod
class NothingLater extends _$NothingLater {
  @override
  Future<void> build() async {}
}

@riverpod
external int scoped(Ref ref);

@riverpod
external Future<int> scopedFamily(Ref ref, String a);

@riverpod
class Scoped extends _$Scoped {
  @override
  int build();
}

@Riverpod(dependencies: [])
class ScopedFamily extends _$ScopedFamily {
  @override
  Stream<int> build(int id);
}

@Riverpod(dependencies: null)
int nullDependencies(Ref ref) => 1;
