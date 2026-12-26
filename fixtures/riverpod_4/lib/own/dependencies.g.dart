// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependencies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(constant)
final constantProvider = ConstantProvider._();

final class ConstantProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ConstantProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'constantProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$constantHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return constant(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$constantHash() => r'83f1ff8971922a29b8349199fe17cd7e53eae4f2';

@ProviderFor(constant2)
final constant2Provider = Constant2Provider._();

final class Constant2Provider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  Constant2Provider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'constant2Provider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$constant2Hash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return constant2(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$constant2Hash() => r'7aad8bee29cd3a5cfce74fc7afd6d929310a1841';

@ProviderFor(called)
final calledProvider = CalledProvider._();

final class CalledProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  CalledProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calledProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calledHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return called(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$calledHash() => r'3f1f955950cca83af1bb23f48806d5c1a1020b70';

@ProviderFor(nullDependencies)
final nullDependenciesProvider = NullDependenciesProvider._();

final class NullDependenciesProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  NullDependenciesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nullDependenciesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nullDependenciesHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return nullDependencies(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$nullDependenciesHash() => r'7bab0f747e16df061ab6c79de2552e7ddff06531';

@ProviderFor(empty)
final emptyProvider = EmptyProvider._();

final class EmptyProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  EmptyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'emptyProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$emptyHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return empty(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$emptyHash() => r'cc4d95ff06fa9cc5aa4589728cbd22d2c0001bf1';

@ProviderFor(single)
final singleProvider = SingleProvider._();

final class SingleProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  SingleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'singleProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[emptyProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          SingleProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = emptyProvider;

  @override
  String debugGetCreateSourceHash() => _$singleHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return single(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$singleHash() => r'05158cdb25bee76c08420c88802d936efa031be6';

@ProviderFor(twice)
final twiceProvider = TwiceProvider._();

final class TwiceProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  TwiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'twiceProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[emptyProvider, singleProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          TwiceProvider.$allTransitiveDependencies0,
          TwiceProvider.$allTransitiveDependencies1,
        ],
      );

  static final $allTransitiveDependencies0 = emptyProvider;
  static final $allTransitiveDependencies1 = singleProvider;

  @override
  String debugGetCreateSourceHash() => _$twiceHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return twice(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$twiceHash() => r'3538533d27d01517358aa8c5ba70cc7c66385ad4';

@ProviderFor(three)
final threeProvider = ThreeFamily._();

final class ThreeProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ThreeProvider._({
    required ThreeFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'threeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = emptyProvider;
  static final $allTransitiveDependencies1 = singleProvider;
  static final $allTransitiveDependencies2 = twiceProvider;

  @override
  String debugGetCreateSourceHash() => _$threeHash();

  @override
  String toString() {
    return r'threeProvider'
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
    return three(ref, argument);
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
    return other is ThreeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$threeHash() => r'a4c2b01dea361507f01e193a0d1012ee50c0f379';

final class ThreeFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  ThreeFamily._()
    : super(
        retry: null,
        name: r'threeProvider',
        dependencies: <ProviderOrFamily>[
          emptyProvider,
          singleProvider,
          twiceProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>[
          ThreeProvider.$allTransitiveDependencies0,
          ThreeProvider.$allTransitiveDependencies1,
          ThreeProvider.$allTransitiveDependencies2,
        ],
        isAutoDispose: true,
      );

  ThreeProvider call(int a) => ThreeProvider._(argument: a, from: this);

  @override
  String toString() => r'threeProvider';
}

@ProviderFor(five)
final fiveProvider = FiveProvider._();

final class FiveProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  FiveProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fiveProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[
          threeProvider,
          singleProvider,
          twiceProvider,
          Provider,
          familyProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          FiveProvider.$allTransitiveDependencies0,
          FiveProvider.$allTransitiveDependencies1,
          FiveProvider.$allTransitiveDependencies2,
          FiveProvider.$allTransitiveDependencies3,
          FiveProvider.$allTransitiveDependencies4,
          FiveProvider.$allTransitiveDependencies5,
          FiveProvider.$allTransitiveDependencies6,
          FiveProvider.$allTransitiveDependencies7,
          FiveProvider.$allTransitiveDependencies8,
        },
      );

  static final $allTransitiveDependencies0 = threeProvider;
  static final $allTransitiveDependencies1 =
      ThreeProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies2 =
      ThreeProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies3 =
      ThreeProvider.$allTransitiveDependencies2;
  static final $allTransitiveDependencies4 = Provider;
  static final $allTransitiveDependencies5 =
      NotifierProvider.$allTransitiveDependencies0;
  static final $allTransitiveDependencies6 =
      NotifierProvider.$allTransitiveDependencies1;
  static final $allTransitiveDependencies7 = familyProvider;
  static final $allTransitiveDependencies8 =
      FamilyNotifierProvider.$allTransitiveDependencies0;

  @override
  String debugGetCreateSourceHash() => _$fiveHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return five(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$fiveHash() => r'5e4997d92be492208b0e1032314cca9a7a158d2c';

@ProviderFor(Notifier)
final Provider = NotifierProvider._();

final class NotifierProvider extends $NotifierProvider<Notifier, int> {
  NotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'Provider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[
          elsewhereProvider,
          elsewhereProvider,
          emptyProvider,
          singleProvider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          NotifierProvider.$allTransitiveDependencies0,
          NotifierProvider.$allTransitiveDependencies1,
          NotifierProvider.$allTransitiveDependencies2,
          NotifierProvider.$allTransitiveDependencies3,
        },
      );

  static final $allTransitiveDependencies0 = elsewhereProvider;
  static final $allTransitiveDependencies1 = elsewhereProvider;
  static final $allTransitiveDependencies2 = emptyProvider;
  static final $allTransitiveDependencies3 = singleProvider;

  @override
  String debugGetCreateSourceHash() => _$notifierHash();

  @$internal
  @override
  Notifier create() => Notifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$notifierHash() => r'675f17ec420c9715c980f2d7a2d27cbdab148a40';

abstract class _$Notifier extends $Notifier<int> {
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

@ProviderFor(FamilyNotifier)
final familyProvider = FamilyNotifierFamily._();

final class FamilyNotifierProvider
    extends $AsyncNotifierProvider<FamilyNotifier, int> {
  FamilyNotifierProvider._({
    required FamilyNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'familyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = _hiddenProvider;

  @override
  String debugGetCreateSourceHash() => _$familyNotifierHash();

  @override
  String toString() {
    return r'familyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FamilyNotifier create() => FamilyNotifier();

  @override
  bool operator ==(Object other) {
    return other is FamilyNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyNotifierHash() => r'5ded5d3113b22c3fd1dfe85e93c6c0c04df45088';

final class FamilyNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          FamilyNotifier,
          AsyncValue<int>,
          int,
          FutureOr<int>,
          int
        > {
  FamilyNotifierFamily._()
    : super(
        retry: null,
        name: r'familyProvider',
        dependencies: <ProviderOrFamily>[_hiddenProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          FamilyNotifierProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  FamilyNotifierProvider call(int a) =>
      FamilyNotifierProvider._(argument: a, from: this);

  @override
  String toString() => r'familyProvider';
}

abstract class _$FamilyNotifier extends $AsyncNotifier<int> {
  late final _$args = ref.$arg as int;
  int get a => _$args;

  FutureOr<int> build(int a);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(_hidden)
final _hiddenProvider = _HiddenProvider._();

final class _HiddenProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  _HiddenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_hiddenProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$_hiddenHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return _hidden(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$_hiddenHash() => r'db6888de49b9263af1e25e5e72426230330186c2';

@ProviderFor(annotated)
@deprecated
@pragma('x')
final annotatedProvider = AnnotatedProvider._();

@deprecated
@pragma('x')
final class AnnotatedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  AnnotatedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'annotatedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$annotatedHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return annotated(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$annotatedHash() => r'1ab97588c77798aa7b68ad32c3cbca85bbecfcc5';

@ProviderFor(two)
final twoProvider = TwoProvider._();

final class TwoProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  TwoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'twoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$twoHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return two(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$twoHash() => r'57101d9cb14c30fd6585a1552a8fc7c0ceb1f70a';

@ProviderFor(scoped)
final scopedProvider = ScopedProvider._();

final class ScopedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ScopedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$scopedHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return scoped(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$scopedHash() => r'062c3d021bf96149094528d3fbc3c684ff7ace91';

@ProviderFor(scopedFuture)
final scopedFutureProvider = ScopedFutureProvider._();

final class ScopedFutureProvider
    extends $FunctionalProvider<AsyncValue<Model>, Model, FutureOr<Model>>
    with $FutureModifier<Model>, $FutureProvider<Model> {
  ScopedFutureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedFutureProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$scopedFutureHash();

  @$internal
  @override
  $FutureProviderElement<Model> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Model> create(Ref ref) {
    return scopedFuture(ref);
  }
}

String _$scopedFutureHash() => r'd3793f43c507840079466ce63c302bb4133825e4';

@ProviderFor(scopedFamily)
final scopedFamilyProvider = ScopedFamilyFamily._();

final class ScopedFamilyProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ScopedFamilyProvider._({
    required ScopedFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'scopedFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$scopedFamilyHash();

  @override
  String toString() {
    return r'scopedFamilyProvider'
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
    return scopedFamily(ref, argument);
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
    return other is ScopedFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$scopedFamilyHash() => r'f4cc67326d13d3e600e88ba98da0de57e5b2fe5a';

final class ScopedFamilyFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  ScopedFamilyFamily._()
    : super(
        retry: null,
        name: r'scopedFamilyProvider',
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
        isAutoDispose: true,
      );

  ScopedFamilyProvider call(int a) =>
      ScopedFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'scopedFamilyProvider';
}
