// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$refTypeHash() => r'a233a9ddba63d98332014a1d51a73e243f571006';

/// See also [refType].
@ProviderFor(refType)
final refTypeProvider = AutoDisposeProvider<int>.internal(
  refType,
  name: r'refTypeProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$refTypeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RefTypeRef = AutoDisposeProviderRef<int>;
String _$untypedRefHash() => r'e58f4e0314c66c7b86bc61885ab32bbfed201dda';

/// See also [untypedRef].
@ProviderFor(untypedRef)
final untypedRefProvider = AutoDisposeProvider<int>.internal(
  untypedRef,
  name: r'untypedRefProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$untypedRefHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UntypedRefRef = AutoDisposeProviderRef<int>;
String _$dynamicRefHash() => r'379d0affa4b7f3b1ecc89f2fa9e0160aa7eaf031';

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

/// See also [dynamicRef].
@ProviderFor(dynamicRef)
const dynamicRefProvider = DynamicRefFamily();

/// See also [dynamicRef].
class DynamicRefFamily extends Family<int> {
  /// See also [dynamicRef].
  const DynamicRefFamily();

  /// See also [dynamicRef].
  DynamicRefProvider call(
    int a,
  ) {
    return DynamicRefProvider(
      a,
    );
  }

  @override
  DynamicRefProvider getProviderOverride(
    covariant DynamicRefProvider provider,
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
  String? get name => r'dynamicRefProvider';
}

/// See also [dynamicRef].
class DynamicRefProvider extends AutoDisposeProvider<int> {
  /// See also [dynamicRef].
  DynamicRefProvider(
    int a,
  ) : this._internal(
          (ref) => dynamicRef(
            ref as DynamicRefRef,
            a,
          ),
          from: dynamicRefProvider,
          name: r'dynamicRefProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$dynamicRefHash,
          dependencies: DynamicRefFamily._dependencies,
          allTransitiveDependencies:
              DynamicRefFamily._allTransitiveDependencies,
          a: a,
        );

  DynamicRefProvider._internal(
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
    int Function(DynamicRefRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DynamicRefProvider._internal(
        (ref) => create(ref as DynamicRefRef),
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
    return _DynamicRefProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DynamicRefProvider && other.a == a;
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
mixin DynamicRefRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _DynamicRefProviderElement extends AutoDisposeProviderElement<int>
    with DynamicRefRef {
  _DynamicRefProviderElement(super.provider);

  @override
  int get a => (origin as DynamicRefProvider).a;
}

String _$withMembersHash() => r'159f3ab404f3bb41233f1b01d1c4763e96129006';

/// See also [WithMembers].
@ProviderFor(WithMembers)
final withMembersProvider =
    AutoDisposeNotifierProvider<WithMembers, int>.internal(
  WithMembers.new,
  name: r'withMembersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$withMembersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WithMembers = AutoDisposeNotifier<int>;
String _$optionalConstructorHash() =>
    r'225b2eeed9557961d3ff70ecb01d49c51f85c9f2';

abstract class _$OptionalConstructor extends BuildlessAutoDisposeNotifier<int> {
  late final int x;

  int build(
    int x,
  );
}

/// See also [OptionalConstructor].
@ProviderFor(OptionalConstructor)
const optionalConstructorProvider = OptionalConstructorFamily();

/// See also [OptionalConstructor].
class OptionalConstructorFamily extends Family<int> {
  /// See also [OptionalConstructor].
  const OptionalConstructorFamily();

  /// See also [OptionalConstructor].
  OptionalConstructorProvider call(
    int x,
  ) {
    return OptionalConstructorProvider(
      x,
    );
  }

  @override
  OptionalConstructorProvider getProviderOverride(
    covariant OptionalConstructorProvider provider,
  ) {
    return call(
      provider.x,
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
  String? get name => r'optionalConstructorProvider';
}

/// See also [OptionalConstructor].
class OptionalConstructorProvider
    extends AutoDisposeNotifierProviderImpl<OptionalConstructor, int> {
  /// See also [OptionalConstructor].
  OptionalConstructorProvider(
    int x,
  ) : this._internal(
          () => OptionalConstructor()..x = x,
          from: optionalConstructorProvider,
          name: r'optionalConstructorProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$optionalConstructorHash,
          dependencies: OptionalConstructorFamily._dependencies,
          allTransitiveDependencies:
              OptionalConstructorFamily._allTransitiveDependencies,
          x: x,
        );

  OptionalConstructorProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.x,
  }) : super.internal();

  final int x;

  @override
  int runNotifierBuild(
    covariant OptionalConstructor notifier,
  ) {
    return notifier.build(
      x,
    );
  }

  @override
  Override overrideWith(OptionalConstructor Function() create) {
    return ProviderOverride(
      origin: this,
      override: OptionalConstructorProvider._internal(
        () => create()..x = x,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        x: x,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<OptionalConstructor, int> createElement() {
    return _OptionalConstructorProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OptionalConstructorProvider && other.x == x;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, x.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OptionalConstructorRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `x` of this provider.
  int get x;
}

class _OptionalConstructorProviderElement
    extends AutoDisposeNotifierProviderElement<OptionalConstructor, int>
    with OptionalConstructorRef {
  _OptionalConstructorProviderElement(super.provider);

  @override
  int get x => (origin as OptionalConstructorProvider).x;
}

String _$finalClassHash() => r'4f0438e5702106a6f340ed0e204c94b032227a94';

/// See also [FinalClass].
@ProviderFor(FinalClass)
final finalClassProvider =
    AutoDisposeNotifierProvider<FinalClass, int>.internal(
  FinalClass.new,
  name: r'finalClassProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$finalClassHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$FinalClass = AutoDisposeNotifier<int>;
String _$baseClassHash() => r'bfeecd2768ffdc98afaa13417f77ebab3f31d041';

/// See also [BaseClass].
@ProviderFor(BaseClass)
final baseClassProvider = AutoDisposeNotifierProvider<BaseClass, int>.internal(
  BaseClass.new,
  name: r'baseClassProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$baseClassHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BaseClass = AutoDisposeNotifier<int>;
String _$legacyRefHash() => r'6bf3d0c1fa85e563528d01259459446edd7043e2';

/// See also [LegacyRef].
@ProviderFor(LegacyRef)
final legacyRefProvider =
    AutoDisposeAsyncNotifierProvider<LegacyRef, void>.internal(
  LegacyRef.new,
  name: r'legacyRefProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$legacyRefHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LegacyRef = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
