// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itself.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fibonacciHash() => r'a88265d61d0f20fc1f9382805ff3b48ace9548f8';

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

/// See also [fibonacci].
@ProviderFor(fibonacci)
const fibonacciProvider = FibonacciFamily();

/// See also [fibonacci].
class FibonacciFamily extends Family<int> {
  /// See also [fibonacci].
  const FibonacciFamily();

  /// See also [fibonacci].
  FibonacciProvider call(
    int n,
  ) {
    return FibonacciProvider(
      n,
    );
  }

  @override
  FibonacciProvider getProviderOverride(
    covariant FibonacciProvider provider,
  ) {
    return call(
      provider.n,
    );
  }

  static final Iterable<ProviderOrFamily> _dependencies = <ProviderOrFamily>[
    fibonacciProvider
  ];

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static final Iterable<ProviderOrFamily> _allTransitiveDependencies =
      <ProviderOrFamily>{
    fibonacciProvider,
    ...?fibonacciProvider.allTransitiveDependencies
  };

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'fibonacciProvider';
}

/// See also [fibonacci].
class FibonacciProvider extends AutoDisposeProvider<int> {
  /// See also [fibonacci].
  FibonacciProvider(
    int n,
  ) : this._internal(
          (ref) => fibonacci(
            ref as FibonacciRef,
            n,
          ),
          from: fibonacciProvider,
          name: r'fibonacciProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fibonacciHash,
          dependencies: FibonacciFamily._dependencies,
          allTransitiveDependencies: FibonacciFamily._allTransitiveDependencies,
          n: n,
        );

  FibonacciProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.n,
  }) : super.internal();

  final int n;

  @override
  Override overrideWith(
    int Function(FibonacciRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FibonacciProvider._internal(
        (ref) => create(ref as FibonacciRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        n: n,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _FibonacciProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FibonacciProvider && other.n == n;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, n.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FibonacciRef on AutoDisposeProviderRef<int> {
  /// The parameter `n` of this provider.
  int get n;
}

class _FibonacciProviderElement extends AutoDisposeProviderElement<int>
    with FibonacciRef {
  _FibonacciProviderElement(super.provider);

  @override
  int get n => (origin as FibonacciProvider).n;
}

String _$afterHash() => r'daa63da6fdfcfb786c67cf1af4ac183f92a16755';

/// See also [after].
@ProviderFor(after)
final afterProvider = Provider<int>.internal(
  after,
  name: r'afterProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$afterHash,
  dependencies: <ProviderOrFamily>[fibonacciProvider],
  allTransitiveDependencies: <ProviderOrFamily>{
    fibonacciProvider,
    ...?fibonacciProvider.allTransitiveDependencies
  },
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AfterRef = ProviderRef<int>;
String _$unknownArgumentHash() => r'14685951e2e8e0ffb99a88c51aa47cd5b0512485';

/// See also [unknownArgument].
@ProviderFor(unknownArgument)
final unknownArgumentProvider = Provider<int>.internal(
  unknownArgument,
  name: r'unknownArgumentProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$unknownArgumentHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UnknownArgumentRef = ProviderRef<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
