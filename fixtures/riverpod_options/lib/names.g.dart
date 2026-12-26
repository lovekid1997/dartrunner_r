// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'names.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$privateHash() => r'191562d98a378802234e0252e7fe24d9b889d1a7';

/// See also [_private].
@ProviderFor(_private)
final my_PrivatePod = Provider<int>.internal(
  _private,
  name: r'my_PrivatePod',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$privateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef _PrivateRef = ProviderRef<int>;
String _$privateFamily2Hash() => r'eec00df1f21aebbf85a3cfdb08a0a535ea1e56ea';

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

/// See also [_privateFamily2].
@ProviderFor(_privateFamily2)
const myFamily_PrivateFamily2ProviderFamily = _PrivateFamily2Family();

/// See also [_privateFamily2].
class _PrivateFamily2Family extends Family<int> {
  /// See also [_privateFamily2].
  const _PrivateFamily2Family();

  /// See also [_privateFamily2].
  _PrivateFamily2Provider call(
    int a, {
    String? b,
  }) {
    return _PrivateFamily2Provider(
      a,
      b: b,
    );
  }

  @override
  _PrivateFamily2Provider getProviderOverride(
    covariant _PrivateFamily2Provider provider,
  ) {
    return call(
      provider.a,
      b: provider.b,
    );
  }

  static final Iterable<ProviderOrFamily> _dependencies = <ProviderOrFamily>{
    my_PrivatePod,
    myFamily_PrivateFamilyProviderFamily,
    myFamilyUPPERProviderFamily,
    myNamed_Pod
  };

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static final Iterable<ProviderOrFamily> _allTransitiveDependencies =
      <ProviderOrFamily>{
    my_PrivatePod,
    ...?my_PrivatePod.allTransitiveDependencies,
    myFamily_PrivateFamilyProviderFamily,
    ...?myFamily_PrivateFamilyProviderFamily.allTransitiveDependencies,
    myFamilyUPPERProviderFamily,
    ...?myFamilyUPPERProviderFamily.allTransitiveDependencies,
    myNamed_Pod,
    ...?myNamed_Pod.allTransitiveDependencies
  };

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'myFamily_PrivateFamily2ProviderFamily';
}

/// See also [_privateFamily2].
class _PrivateFamily2Provider extends AutoDisposeProvider<int> {
  /// See also [_privateFamily2].
  _PrivateFamily2Provider(
    int a, {
    String? b,
  }) : this._internal(
          (ref) => _privateFamily2(
            ref as _PrivateFamily2Ref,
            a,
            b: b,
          ),
          from: myFamily_PrivateFamily2ProviderFamily,
          name: r'myFamily_PrivateFamily2ProviderFamily',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$privateFamily2Hash,
          dependencies: _PrivateFamily2Family._dependencies,
          allTransitiveDependencies:
              _PrivateFamily2Family._allTransitiveDependencies,
          a: a,
          b: b,
        );

  _PrivateFamily2Provider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
  }) : super.internal();

  final int a;
  final String? b;

  @override
  Override overrideWith(
    int Function(_PrivateFamily2Ref provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: _PrivateFamily2Provider._internal(
        (ref) => create(ref as _PrivateFamily2Ref),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _PrivateFamily2ProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is _PrivateFamily2Provider && other.a == a && other.b == b;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin _PrivateFamily2Ref on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  String? get b;
}

class _PrivateFamily2ProviderElement extends AutoDisposeProviderElement<int>
    with _PrivateFamily2Ref {
  _PrivateFamily2ProviderElement(super.provider);

  @override
  int get a => (origin as _PrivateFamily2Provider).a;
  @override
  String? get b => (origin as _PrivateFamily2Provider).b;
}

String _$privateFamilyHash() => r'be02a3a4862db005f0024327c9e09aeffd702d31';

/// See also [_privateFamily].
@ProviderFor(_privateFamily)
const myFamily_PrivateFamilyProviderFamily = _PrivateFamilyFamily();

/// See also [_privateFamily].
class _PrivateFamilyFamily extends Family<int> {
  /// See also [_privateFamily].
  const _PrivateFamilyFamily();

  /// See also [_privateFamily].
  _PrivateFamilyProvider call(
    int a,
  ) {
    return _PrivateFamilyProvider(
      a,
    );
  }

  @override
  _PrivateFamilyProvider getProviderOverride(
    covariant _PrivateFamilyProvider provider,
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
  String? get name => r'myFamily_PrivateFamilyProviderFamily';
}

/// See also [_privateFamily].
class _PrivateFamilyProvider extends AutoDisposeProvider<int> {
  /// See also [_privateFamily].
  _PrivateFamilyProvider(
    int a,
  ) : this._internal(
          (ref) => _privateFamily(
            ref as _PrivateFamilyRef,
            a,
          ),
          from: myFamily_PrivateFamilyProviderFamily,
          name: r'myFamily_PrivateFamilyProviderFamily',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$privateFamilyHash,
          dependencies: _PrivateFamilyFamily._dependencies,
          allTransitiveDependencies:
              _PrivateFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  _PrivateFamilyProvider._internal(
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
    int Function(_PrivateFamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: _PrivateFamilyProvider._internal(
        (ref) => create(ref as _PrivateFamilyRef),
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
    return _PrivateFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is _PrivateFamilyProvider && other.a == a;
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
mixin _PrivateFamilyRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _PrivateFamilyProviderElement extends AutoDisposeProviderElement<int>
    with _PrivateFamilyRef {
  _PrivateFamilyProviderElement(super.provider);

  @override
  int get a => (origin as _PrivateFamilyProvider).a;
}

String _$uPPERHash() => r'e45f142a058b193e96e0004a773ba9f70555d7a8';

abstract class _$UPPER extends BuildlessAutoDisposeNotifier<int> {
  late final int a;

  int build([
    int a = 1,
  ]);
}

/// See also [UPPER].
@ProviderFor(UPPER)
const myFamilyUPPERProviderFamily = UPPERFamily();

/// See also [UPPER].
class UPPERFamily extends Family<int> {
  /// See also [UPPER].
  const UPPERFamily();

  /// See also [UPPER].
  UPPERProvider call([
    int a = 1,
  ]) {
    return UPPERProvider(
      a,
    );
  }

  @override
  UPPERProvider getProviderOverride(
    covariant UPPERProvider provider,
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
  String? get name => r'myFamilyUPPERProviderFamily';
}

/// See also [UPPER].
class UPPERProvider extends AutoDisposeNotifierProviderImpl<UPPER, int> {
  /// See also [UPPER].
  UPPERProvider([
    int a = 1,
  ]) : this._internal(
          () => UPPER()..a = a,
          from: myFamilyUPPERProviderFamily,
          name: r'myFamilyUPPERProviderFamily',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$uPPERHash,
          dependencies: UPPERFamily._dependencies,
          allTransitiveDependencies: UPPERFamily._allTransitiveDependencies,
          a: a,
        );

  UPPERProvider._internal(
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
  int runNotifierBuild(
    covariant UPPER notifier,
  ) {
    return notifier.build(
      a,
    );
  }

  @override
  Override overrideWith(UPPER Function() create) {
    return ProviderOverride(
      origin: this,
      override: UPPERProvider._internal(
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
  AutoDisposeNotifierProviderElement<UPPER, int> createElement() {
    return _UPPERProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UPPERProvider && other.a == a;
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
mixin UPPERRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _UPPERProviderElement
    extends AutoDisposeNotifierProviderElement<UPPER, int> with UPPERRef {
  _UPPERProviderElement(super.provider);

  @override
  int get a => (origin as UPPERProvider).a;
}

String _$named_Hash() => r'89724344effb4ae47926373064abdbf4a1902298';

/// See also [Named_].
@ProviderFor(Named_)
final myNamed_Pod = AutoDisposeStreamNotifierProvider<Named_, String>.internal(
  Named_.new,
  name: r'myNamed_Pod',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$named_Hash,
  dependencies: const <ProviderOrFamily>[],
  allTransitiveDependencies: const <ProviderOrFamily>{},
);

typedef _$Named_ = AutoDisposeStreamNotifier<String>;
String _$hiddenHash() => r'2af210aaa7c0186d30e9ed4d0774424208eafa9e';

/// See also [_Hidden].
@ProviderFor(_Hidden)
final my_HiddenPod = AutoDisposeNotifierProvider<_Hidden, int>.internal(
  _Hidden.new,
  name: r'my_HiddenPod',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$hiddenHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$_Hidden = AutoDisposeNotifier<int>;
String _$hiddenFamilyHash() => r'dce725940204ee5f0a9b39d07a738ac3627863f3';

abstract class _$_HiddenFamily extends BuildlessAutoDisposeAsyncNotifier<int> {
  late final int a;

  FutureOr<int> build(
    int a,
  );
}

/// See also [_HiddenFamily].
@ProviderFor(_HiddenFamily)
const myFamily_HiddenFamilyProviderFamily = _HiddenFamilyFamily();

/// See also [_HiddenFamily].
class _HiddenFamilyFamily extends Family<AsyncValue<int>> {
  /// See also [_HiddenFamily].
  const _HiddenFamilyFamily();

  /// See also [_HiddenFamily].
  _HiddenFamilyProvider call(
    int a,
  ) {
    return _HiddenFamilyProvider(
      a,
    );
  }

  @override
  _HiddenFamilyProvider getProviderOverride(
    covariant _HiddenFamilyProvider provider,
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
  String? get name => r'myFamily_HiddenFamilyProviderFamily';
}

/// See also [_HiddenFamily].
class _HiddenFamilyProvider
    extends AutoDisposeAsyncNotifierProviderImpl<_HiddenFamily, int> {
  /// See also [_HiddenFamily].
  _HiddenFamilyProvider(
    int a,
  ) : this._internal(
          () => _HiddenFamily()..a = a,
          from: myFamily_HiddenFamilyProviderFamily,
          name: r'myFamily_HiddenFamilyProviderFamily',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$hiddenFamilyHash,
          dependencies: _HiddenFamilyFamily._dependencies,
          allTransitiveDependencies:
              _HiddenFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  _HiddenFamilyProvider._internal(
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
    covariant _HiddenFamily notifier,
  ) {
    return notifier.build(
      a,
    );
  }

  @override
  Override overrideWith(_HiddenFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: _HiddenFamilyProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<_HiddenFamily, int> createElement() {
    return _HiddenFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is _HiddenFamilyProvider && other.a == a;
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
mixin _HiddenFamilyRef on AutoDisposeAsyncNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _HiddenFamilyProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<_HiddenFamily, int>
    with _HiddenFamilyRef {
  _HiddenFamilyProviderElement(super.provider);

  @override
  int get a => (origin as _HiddenFamilyProvider).a;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
