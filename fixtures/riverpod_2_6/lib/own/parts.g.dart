// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$inLibraryHash() => r'c003d96d45af6c67dd03793d81a9d8fcea7666fc';

/// See also [inLibrary].
@ProviderFor(inLibrary)
final inLibraryProvider = AutoDisposeProvider<int>.internal(
  inLibrary,
  name: r'inLibraryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$inLibraryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef InLibraryRef = AutoDisposeProviderRef<int>;
String _$inPartHash() => r'026634596b2b445ba2bf040e969ce7bf13d255a3';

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

/// See also [inPart].
@ProviderFor(inPart)
const inPartProvider = InPartFamily();

/// See also [inPart].
class InPartFamily extends Family<int> {
  /// See also [inPart].
  const InPartFamily();

  /// See also [inPart].
  InPartProvider call(
    int a,
  ) {
    return InPartProvider(
      a,
    );
  }

  @override
  InPartProvider getProviderOverride(
    covariant InPartProvider provider,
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
  String? get name => r'inPartProvider';
}

/// See also [inPart].
class InPartProvider extends AutoDisposeProvider<int> {
  /// See also [inPart].
  InPartProvider(
    int a,
  ) : this._internal(
          (ref) => inPart(
            ref as InPartRef,
            a,
          ),
          from: inPartProvider,
          name: r'inPartProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$inPartHash,
          dependencies: InPartFamily._dependencies,
          allTransitiveDependencies: InPartFamily._allTransitiveDependencies,
          a: a,
        );

  InPartProvider._internal(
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
    int Function(InPartRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: InPartProvider._internal(
        (ref) => create(ref as InPartRef),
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
    return _InPartProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is InPartProvider && other.a == a;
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
mixin InPartRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _InPartProviderElement extends AutoDisposeProviderElement<int>
    with InPartRef {
  _InPartProviderElement(super.provider);

  @override
  int get a => (origin as InPartProvider).a;
}

String _$inLibraryHash() => r'518332bf251060e289114687518d10d9793577c2';

/// See also [InLibrary].
@ProviderFor(InLibrary)
final inLibraryProvider = AutoDisposeNotifierProvider<InLibrary, int>.internal(
  InLibrary.new,
  name: r'inLibraryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$inLibraryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$InLibrary = AutoDisposeNotifier<int>;
String _$inPartHash() => r'583c82140fa6f7fc7c5aa229024c32371e4af22e';

/// See also [InPart].
@ProviderFor(InPart)
final inPartProvider = AutoDisposeAsyncNotifierProvider<InPart, int>.internal(
  InPart.new,
  name: r'inPartProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$inPartHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$InPart = AutoDisposeAsyncNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
