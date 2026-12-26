// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transitive.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(a)
final aProvider = AProvider._();

final class AProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  AProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$aHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return a(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$aHash() => r'0f516f74d8cb7840d1ca1c0b9ac7785f9b347f20';

@ProviderFor(b)
final bProvider = BProvider._();

final class BProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  BProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[aProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          BProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = aProvider;

  @override
  String debugGetCreateSourceHash() => _$bHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return b(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$bHash() => r'a36d552e461686aac89e9355fe00c6332a3b3a2c';

@ProviderFor(c)
final cProvider = CFamily._();

final class CProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  CProvider._({required CFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'cProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  static final $allTransitiveDependencies0 = aProvider;
  static final $allTransitiveDependencies1 = bProvider;
  static final $allTransitiveDependencies2 = scopedProvider;

  @override
  String debugGetCreateSourceHash() => _$cHash();

  @override
  String toString() {
    return r'cProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as int;
    return c(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cHash() => r'065fbd7896edfff9aea1cf054ae41af039f002ef';

final class CFamily extends $Family with $FunctionalFamilyOverride<int, int> {
  CFamily._()
    : super(
        retry: null,
        name: r'cProvider',
        dependencies: <ProviderOrFamily>[aProvider, bProvider, scopedProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          CProvider.$allTransitiveDependencies0,
          CProvider.$allTransitiveDependencies1,
          CProvider.$allTransitiveDependencies2,
        ],
        isAutoDispose: true,
      );

  CProvider call(int id) => CProvider._(argument: id, from: this);

  @override
  String toString() => r'cProvider';
}

@ProviderFor(D)
final dProvider = DProvider._();

final class DProvider extends $NotifierProvider<D, int> {
  DProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[
          cProvider,
          bProvider,
          aProvider,
          scopedProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          DProvider.$allTransitiveDependencies0,
          DProvider.$allTransitiveDependencies1,
          DProvider.$allTransitiveDependencies2,
          DProvider.$allTransitiveDependencies3,
          DProvider.$allTransitiveDependencies4,
        },
      );

  static final $allTransitiveDependencies0 = cProvider;
  static final $allTransitiveDependencies1 =
      CProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      CProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 =
      CProvider.$allTransitiveDependencies2;
  static final $allTransitiveDependencies4 = scopedProvider;

  @override
  String debugGetCreateSourceHash() => _$dHash();

  @$internal
  @override
  D create() => D();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$dHash() => r'9a04112b378d4cdb4210ccf50e6e5810de3d73b1';

abstract class _$D extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(E)
final eProvider = EFamily._();

final class EProvider<T> extends $NotifierProvider<E<T>, int> {
  EProvider._({required EFamily super.from, required T super.argument})
    : super(
        retry: null,
        name: r'eProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  static final $allTransitiveDependencies0 = dProvider;
  static final $allTransitiveDependencies1 =
      DProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      DProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 =
      DProvider.$allTransitiveDependencies2;
  static final $allTransitiveDependencies4 =
      DProvider.$allTransitiveDependencies3;
  static final $allTransitiveDependencies5 =
      DProvider.$allTransitiveDependencies4;
  static final $allTransitiveDependencies6 = scopedFamilyProvider;
  static final $allTransitiveDependencies7 = everythingProvider;

  @override
  String debugGetCreateSourceHash() => _$eHash();

  @override
  String toString() {
    return r'eProvider'
        '<${T}>'
        '($argument)';
  }

  @$internal
  @override
  E<T> create() => E<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$eHash() => r'd34d42f2224eb30e05fcb50944a5c24160ed17e8';

final class EFamily extends $Family {
  EFamily._()
    : super(
        retry: null,
        name: r'eProvider',
        dependencies: <ProviderOrFamily>[
          dProvider,
          scopedFamilyProvider,
          everythingProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          EProvider.$allTransitiveDependencies0,
          EProvider.$allTransitiveDependencies1,
          EProvider.$allTransitiveDependencies2,
          EProvider.$allTransitiveDependencies3,
          EProvider.$allTransitiveDependencies4,
          EProvider.$allTransitiveDependencies5,
          EProvider.$allTransitiveDependencies6,
          EProvider.$allTransitiveDependencies7,
        },
        isAutoDispose: true,
      );

  EProvider<T> call<T>(T value) => EProvider<T>._(argument: value, from: this);

  @override
  String toString() => r'eProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(E<T> Function<T>() create) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as EProvider;
      return provider._captureGenerics(<T>() {
        provider as EProvider<T>;
        return provider.$view(create: create<T>).$createElement(pointer);
      });
    },
  );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(int Function<T>(Ref ref, E<T> notifier) build) =>
      $FamilyOverride(
        from: this,
        createElement: (pointer) {
          final provider = pointer.origin as EProvider;
          return provider._captureGenerics(<T>() {
            provider as EProvider<T>;
            return provider
                .$view(runNotifierBuildOverride: build<T>)
                .$createElement(pointer);
          });
        },
      );
}

abstract class _$E<T> extends $Notifier<int> {
  late final _$args = ref.$arg as T;
  T get value => _$args;

  int build(T value);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(f)
final fProvider = FProvider._();

final class FProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  FProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[eProvider, customName],
        $allTransitiveDependencies: <ProviderOrFamily>{
          FProvider.$allTransitiveDependencies0,
          FProvider.$allTransitiveDependencies1,
          FProvider.$allTransitiveDependencies2,
          FProvider.$allTransitiveDependencies3,
          FProvider.$allTransitiveDependencies4,
          FProvider.$allTransitiveDependencies5,
          FProvider.$allTransitiveDependencies6,
          FProvider.$allTransitiveDependencies7,
          FProvider.$allTransitiveDependencies8,
          FProvider.$allTransitiveDependencies9,
        },
      );

  static final $allTransitiveDependencies0 = eProvider;
  static final $allTransitiveDependencies1 =
      EProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      EProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 =
      EProvider.$allTransitiveDependencies2;
  static final $allTransitiveDependencies4 =
      EProvider.$allTransitiveDependencies3;
  static final $allTransitiveDependencies5 =
      EProvider.$allTransitiveDependencies4;
  static final $allTransitiveDependencies6 =
      EProvider.$allTransitiveDependencies5;
  static final $allTransitiveDependencies7 =
      EProvider.$allTransitiveDependencies6;
  static final $allTransitiveDependencies8 =
      EProvider.$allTransitiveDependencies7;
  static final $allTransitiveDependencies9 = customName;

  @override
  String debugGetCreateSourceHash() => _$fHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return f(ref);
  }
}

String _$fHash() => r'7e2ce17cdefe48f304892d5c46b0b4a4aa31b467';
