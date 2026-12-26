// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependencies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$constantHash() => r'83f1ff8971922a29b8349199fe17cd7e53eae4f2';

/// See also [constant].
@ProviderFor(constant)
final constantProvider = Provider<int>.internal(
  constant,
  name: r'constantProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$constantHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConstantRef = ProviderRef<int>;
String _$constant2Hash() => r'7aad8bee29cd3a5cfce74fc7afd6d929310a1841';

/// See also [constant2].
@ProviderFor(constant2)
final constant2Provider = Provider<int>.internal(
  constant2,
  name: r'constant2Provider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$constant2Hash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef Constant2Ref = ProviderRef<int>;
String _$calledHash() => r'3f1f955950cca83af1bb23f48806d5c1a1020b70';

/// See also [called].
@ProviderFor(called)
final calledProvider = AutoDisposeProvider<int>.internal(
  called,
  name: r'calledProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$calledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CalledRef = AutoDisposeProviderRef<int>;
String _$nullDependenciesHash() => r'7bab0f747e16df061ab6c79de2552e7ddff06531';

/// See also [nullDependencies].
@ProviderFor(nullDependencies)
final nullDependenciesProvider = AutoDisposeProvider<int>.internal(
  nullDependencies,
  name: r'nullDependenciesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$nullDependenciesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NullDependenciesRef = AutoDisposeProviderRef<int>;
String _$emptyHash() => r'cc4d95ff06fa9cc5aa4589728cbd22d2c0001bf1';

/// See also [empty].
@ProviderFor(empty)
final emptyProvider = AutoDisposeProvider<int>.internal(
  empty,
  name: r'emptyProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$emptyHash,
  dependencies: const <ProviderOrFamily>[],
  allTransitiveDependencies: const <ProviderOrFamily>{},
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EmptyRef = AutoDisposeProviderRef<int>;
String _$singleHash() => r'05158cdb25bee76c08420c88802d936efa031be6';

/// See also [single].
@ProviderFor(single)
final singleProvider = AutoDisposeProvider<int>.internal(
  single,
  name: r'singleProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$singleHash,
  dependencies: <ProviderOrFamily>[emptyProvider],
  allTransitiveDependencies: <ProviderOrFamily>{
    emptyProvider,
    ...?emptyProvider.allTransitiveDependencies
  },
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SingleRef = AutoDisposeProviderRef<int>;
String _$twiceHash() => r'3538533d27d01517358aa8c5ba70cc7c66385ad4';

/// See also [twice].
@ProviderFor(twice)
final twiceProvider = AutoDisposeProvider<int>.internal(
  twice,
  name: r'twiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$twiceHash,
  dependencies: <ProviderOrFamily>[emptyProvider, singleProvider],
  allTransitiveDependencies: <ProviderOrFamily>{
    emptyProvider,
    ...?emptyProvider.allTransitiveDependencies,
    singleProvider,
    ...?singleProvider.allTransitiveDependencies
  },
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TwiceRef = AutoDisposeProviderRef<int>;
String _$threeHash() => r'a4c2b01dea361507f01e193a0d1012ee50c0f379';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [three].
@ProviderFor(three)
const threeProvider = ThreeFamily();

/// See also [three].
class ThreeFamily extends Family<int> {
  /// See also [three].
  const ThreeFamily();

  /// See also [three].
  ThreeProvider call(
    int a,
  ) {
    return ThreeProvider(
      a,
    );
  }

  @override
  ThreeProvider getProviderOverride(
    covariant ThreeProvider provider,
  ) {
    return call(
      provider.a,
    );
  }

  static final Iterable<ProviderOrFamily> _dependencies = <ProviderOrFamily>[
    emptyProvider,
    singleProvider,
    twiceProvider
  ];

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static final Iterable<ProviderOrFamily> _allTransitiveDependencies =
      <ProviderOrFamily>{
    emptyProvider,
    ...?emptyProvider.allTransitiveDependencies,
    singleProvider,
    ...?singleProvider.allTransitiveDependencies,
    twiceProvider,
    ...?twiceProvider.allTransitiveDependencies
  };

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'threeProvider';
}

/// See also [three].
class ThreeProvider extends AutoDisposeProvider<int> {
  /// See also [three].
  ThreeProvider(
    int a,
  ) : this._internal(
          (ref) => three(
            ref as ThreeRef,
            a,
          ),
          from: threeProvider,
          name: r'threeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$threeHash,
          dependencies: ThreeFamily._dependencies,
          allTransitiveDependencies: ThreeFamily._allTransitiveDependencies,
          a: a,
        );

  ThreeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
  }) : super.internal();

  final int a;

  @override
  Override overrideWith(
    int Function(ThreeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ThreeProvider._internal(
        (ref) => create(ref as ThreeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _ThreeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ThreeProvider && other.a == a;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ThreeRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _ThreeProviderElement extends AutoDisposeProviderElement<int>
    with ThreeRef {
  _ThreeProviderElement(super.provider);

  @override
  int get a => (origin as ThreeProvider).a;
}

String _$fiveHash() => r'5e4997d92be492208b0e1032314cca9a7a158d2c';

/// See also [five].
@ProviderFor(five)
final fiveProvider = AutoDisposeProvider<int>.internal(
  five,
  name: r'fiveProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$fiveHash,
  dependencies: <ProviderOrFamily>{
    threeProvider,
    singleProvider,
    twiceProvider,
    notifierProvider,
    familyNotifierProvider
  },
  allTransitiveDependencies: <ProviderOrFamily>{
    threeProvider,
    ...?threeProvider.allTransitiveDependencies,
    singleProvider,
    ...?singleProvider.allTransitiveDependencies,
    twiceProvider,
    ...?twiceProvider.allTransitiveDependencies,
    notifierProvider,
    ...?notifierProvider.allTransitiveDependencies,
    familyNotifierProvider,
    ...?familyNotifierProvider.allTransitiveDependencies
  },
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FiveRef = AutoDisposeProviderRef<int>;
String _$hiddenHash() => r'db6888de49b9263af1e25e5e72426230330186c2';

/// See also [_hidden].
@ProviderFor(_hidden)
final _hiddenProvider = AutoDisposeProvider<int>.internal(
  _hidden,
  name: r'_hiddenProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$hiddenHash,
  dependencies: const <ProviderOrFamily>[],
  allTransitiveDependencies: const <ProviderOrFamily>{},
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef _HiddenRef = AutoDisposeProviderRef<int>;
String _$annotatedHash() => r'1ab97588c77798aa7b68ad32c3cbca85bbecfcc5';

/// See also [annotated].
@ProviderFor(annotated)
final annotatedProvider = AutoDisposeProvider<int>.internal(
  annotated,
  name: r'annotatedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$annotatedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AnnotatedRef = AutoDisposeProviderRef<int>;
String _$twoHash() => r'57101d9cb14c30fd6585a1552a8fc7c0ceb1f70a';

/// See also [two].
@ProviderFor(two)
final twoProvider = AutoDisposeProvider<int>.internal(
  two,
  name: r'twoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$twoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TwoRef = AutoDisposeProviderRef<int>;
String _$scopedHash() => r'062c3d021bf96149094528d3fbc3c684ff7ace91';

/// See also [scoped].
@ProviderFor(scoped)
final scopedProvider = AutoDisposeProvider<int>.internal(
  (_) => throw UnsupportedError(
    'The provider "scopedProvider" is expected to get overridden/scoped, '
    'but was accessed without an override.',
  ),
  name: r'scopedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$scopedHash,
  dependencies: const <ProviderOrFamily>[],
  allTransitiveDependencies: const <ProviderOrFamily>{},
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ScopedRef = AutoDisposeProviderRef<int>;
String _$scopedFutureHash() => r'd3793f43c507840079466ce63c302bb4133825e4';

/// See also [scopedFuture].
@ProviderFor(scopedFuture)
final scopedFutureProvider = AutoDisposeFutureProvider<Model>.internal(
  (_) => throw UnsupportedError(
    'The provider "scopedFutureProvider" is expected to get overridden/scoped, '
    'but was accessed without an override.',
  ),
  name: r'scopedFutureProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$scopedFutureHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ScopedFutureRef = AutoDisposeFutureProviderRef<Model>;
String _$scopedFamilyHash() => r'f4cc67326d13d3e600e88ba98da0de57e5b2fe5a';

/// See also [scopedFamily].
@ProviderFor(scopedFamily)
const scopedFamilyProvider = ScopedFamilyFamily();

/// See also [scopedFamily].
class ScopedFamilyFamily extends Family<int> {
  /// See also [scopedFamily].
  const ScopedFamilyFamily();

  /// See also [scopedFamily].
  ScopedFamilyProvider call(
    int a,
  ) {
    return ScopedFamilyProvider(
      a,
    );
  }

  @override
  ScopedFamilyProvider getProviderOverride(
    covariant ScopedFamilyProvider provider,
  ) {
    return call(
      provider.a,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'scopedFamilyProvider';
}

/// See also [scopedFamily].
class ScopedFamilyProvider extends AutoDisposeProvider<int> {
  /// See also [scopedFamily].
  ScopedFamilyProvider(
    int a,
  ) : this._internal(
          (ref) => scopedFamily(
            ref as ScopedFamilyRef,
            a,
          ),
          from: scopedFamilyProvider,
          name: r'scopedFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$scopedFamilyHash,
          dependencies: ScopedFamilyFamily._dependencies,
          allTransitiveDependencies:
              ScopedFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  ScopedFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
  }) : super.internal();

  final int a;

  @override
  Override overrideWith(
    int Function(ScopedFamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ScopedFamilyProvider._internal(
        (ref) => create(ref as ScopedFamilyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _ScopedFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ScopedFamilyProvider && other.a == a;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ScopedFamilyRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _ScopedFamilyProviderElement extends AutoDisposeProviderElement<int>
    with ScopedFamilyRef {
  _ScopedFamilyProviderElement(super.provider);

  @override
  int get a => (origin as ScopedFamilyProvider).a;
}

String _$notifierHash() => r'675f17ec420c9715c980f2d7a2d27cbdab148a40';

/// See also [Notifier].
@ProviderFor(Notifier)
final notifierProvider = NotifierProvider<Notifier, int>.internal(
  Notifier.new,
  name: r'notifierProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$notifierHash,
  dependencies: <ProviderOrFamily>{
    elsewhereProvider,
    elsewhereProvider,
    emptyProvider,
    singleProvider
  },
  allTransitiveDependencies: <ProviderOrFamily>{
    elsewhereProvider,
    ...?elsewhereProvider.allTransitiveDependencies,
    elsewhereProvider,
    ...?elsewhereProvider.allTransitiveDependencies,
    emptyProvider,
    ...?emptyProvider.allTransitiveDependencies,
    singleProvider,
    ...?singleProvider.allTransitiveDependencies
  },
);

typedef _$Notifier = Notifier<int>;
String _$familyNotifierHash() => r'5ded5d3113b22c3fd1dfe85e93c6c0c04df45088';

abstract class _$FamilyNotifier extends BuildlessAutoDisposeAsyncNotifier<int> {
  late final int a;

  FutureOr<int> build(
    int a,
  );
}

/// See also [FamilyNotifier].
@ProviderFor(FamilyNotifier)
const familyNotifierProvider = FamilyNotifierFamily();

/// See also [FamilyNotifier].
class FamilyNotifierFamily extends Family<AsyncValue<int>> {
  /// See also [FamilyNotifier].
  const FamilyNotifierFamily();

  /// See also [FamilyNotifier].
  FamilyNotifierProvider call(
    int a,
  ) {
    return FamilyNotifierProvider(
      a,
    );
  }

  @override
  FamilyNotifierProvider getProviderOverride(
    covariant FamilyNotifierProvider provider,
  ) {
    return call(
      provider.a,
    );
  }

  static final Iterable<ProviderOrFamily> _dependencies = <ProviderOrFamily>[
    _hiddenProvider
  ];

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static final Iterable<ProviderOrFamily> _allTransitiveDependencies =
      <ProviderOrFamily>{
    _hiddenProvider,
    ...?_hiddenProvider.allTransitiveDependencies
  };

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'familyNotifierProvider';
}

/// See also [FamilyNotifier].
class FamilyNotifierProvider
    extends AutoDisposeAsyncNotifierProviderImpl<FamilyNotifier, int> {
  /// See also [FamilyNotifier].
  FamilyNotifierProvider(
    int a,
  ) : this._internal(
          () => FamilyNotifier()..a = a,
          from: familyNotifierProvider,
          name: r'familyNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$familyNotifierHash,
          dependencies: FamilyNotifierFamily._dependencies,
          allTransitiveDependencies:
              FamilyNotifierFamily._allTransitiveDependencies,
          a: a,
        );

  FamilyNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
  }) : super.internal();

  final int a;

  @override
  FutureOr<int> runNotifierBuild(
    covariant FamilyNotifier notifier,
  ) {
    return notifier.build(
      a,
    );
  }

  @override
  Override overrideWith(FamilyNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: FamilyNotifierProvider._internal(
        () => create()..a = a,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<FamilyNotifier, int> createElement() {
    return _FamilyNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyNotifierProvider && other.a == a;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FamilyNotifierRef on AutoDisposeAsyncNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _FamilyNotifierProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<FamilyNotifier, int>
    with FamilyNotifierRef {
  _FamilyNotifierProviderElement(super.provider);

  @override
  int get a => (origin as FamilyNotifierProvider).a;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
