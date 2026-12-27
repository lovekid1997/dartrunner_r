// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'two_imports.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@r.ProviderFor(both)
final bothProvider = BothProvider._();

final class BothProvider
    extends r.$FunctionalProvider<base.AsyncValue<int>, int, r.FutureOr<int>>
    with r.$FutureModifier<int>, r.$FutureProvider<int> {
  BothProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bothProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bothHash();

  @r.$internal
  @override
  r.$FutureProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$FutureProviderElement(pointer);

  @override
  r.FutureOr<int> create(base.Ref ref) {
    return both(ref);
  }
}

String _$bothHash() => r'4d5972ccf14d6769bbbabbfd95e02fe6f7a0fe2e';

@r.ProviderFor(Both)
final bothProvider = BothFamily._();

final class BothProvider extends r.$NotifierProvider<Both, int> {
  BothProvider._({required BothFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'bothProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bothHash();

  @override
  String toString() {
    return r'bothProvider'
        ''
        '($argument)';
  }

  @r.$internal
  @override
  Both create() => Both();

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BothProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bothHash() => r'2b3316663a74d618e7009facaeaae93a6124905d';

final class BothFamily extends r.$Family
    with r.$ClassFamilyOverride<Both, int, int, int, int> {
  BothFamily._()
    : super(
        retry: null,
        name: r'bothProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BothProvider call(int id) => BothProvider._(argument: id, from: this);

  @override
  String toString() => r'bothProvider';
}

abstract class _$Both extends r.$Notifier<int> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  int build(int id);
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<int, int>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              base.AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
