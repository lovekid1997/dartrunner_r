// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bodies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$stringsHash() => r'a1c36c2fd711be87a22c08f6ce5a62e52d1144ef';

/// See also [strings].
@ProviderFor(strings)
final stringsProvider = AutoDisposeProvider<String>.internal(
  strings,
  name: r'stringsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$stringsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StringsRef = AutoDisposeProviderRef<String>;
String _$expressionsHash() => r'337bdb29b02498f5905474f648f602df713d9d6e';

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

/// See also [expressions].
@ProviderFor(expressions)
const expressionsProvider = ExpressionsFamily();

/// See also [expressions].
class ExpressionsFamily extends Family<Object?> {
  /// See also [expressions].
  const ExpressionsFamily();

  /// See also [expressions].
  ExpressionsProvider call(
    int n,
  ) {
    return ExpressionsProvider(
      n,
    );
  }

  @override
  ExpressionsProvider getProviderOverride(
    covariant ExpressionsProvider provider,
  ) {
    return call(
      provider.n,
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
  String? get name => r'expressionsProvider';
}

/// See also [expressions].
class ExpressionsProvider extends AutoDisposeProvider<Object?> {
  /// See also [expressions].
  ExpressionsProvider(
    int n,
  ) : this._internal(
          (ref) => expressions(
            ref as ExpressionsRef,
            n,
          ),
          from: expressionsProvider,
          name: r'expressionsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$expressionsHash,
          dependencies: ExpressionsFamily._dependencies,
          allTransitiveDependencies:
              ExpressionsFamily._allTransitiveDependencies,
          n: n,
        );

  ExpressionsProvider._internal(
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
    Object? Function(ExpressionsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExpressionsProvider._internal(
        (ref) => create(ref as ExpressionsRef),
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
  AutoDisposeProviderElement<Object?> createElement() {
    return _ExpressionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExpressionsProvider && other.n == n;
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
mixin ExpressionsRef on AutoDisposeProviderRef<Object?> {
  /// The parameter `n` of this provider.
  int get n;
}

class _ExpressionsProviderElement extends AutoDisposeProviderElement<Object?>
    with ExpressionsRef {
  _ExpressionsProviderElement(super.provider);

  @override
  int get n => (origin as ExpressionsProvider).n;
}

String _$boolsHash() => r'6523d55aedf05f811e610b9456150557a6d06725';

/// See also [bools].
@ProviderFor(bools)
final boolsProvider = AutoDisposeProvider<bool>.internal(
  bools,
  name: r'boolsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$boolsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef BoolsRef = AutoDisposeProviderRef<bool>;
String _$statementsHash() => r'981299c4fdddc67268a154598fbee8a01ac6d9e5';

/// See also [statements].
@ProviderFor(statements)
final statementsProvider = AutoDisposeFutureProvider<int>.internal(
  statements,
  name: r'statementsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$statementsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StatementsRef = AutoDisposeFutureProviderRef<int>;
String _$generatorHash() => r'd9eb58dad32cdb763e414754d9072254698de48a';

/// See also [generator].
@ProviderFor(generator)
const generatorProvider = GeneratorFamily();

/// See also [generator].
class GeneratorFamily extends Family<AsyncValue<int>> {
  /// See also [generator].
  const GeneratorFamily();

  /// See also [generator].
  GeneratorProvider call({
    required Kind kind,
  }) {
    return GeneratorProvider(
      kind: kind,
    );
  }

  @override
  GeneratorProvider getProviderOverride(
    covariant GeneratorProvider provider,
  ) {
    return call(
      kind: provider.kind,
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
  String? get name => r'generatorProvider';
}

/// See also [generator].
class GeneratorProvider extends AutoDisposeStreamProvider<int> {
  /// See also [generator].
  GeneratorProvider({
    required Kind kind,
  }) : this._internal(
          (ref) => generator(
            ref as GeneratorRef,
            kind: kind,
          ),
          from: generatorProvider,
          name: r'generatorProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$generatorHash,
          dependencies: GeneratorFamily._dependencies,
          allTransitiveDependencies: GeneratorFamily._allTransitiveDependencies,
          kind: kind,
        );

  GeneratorProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.kind,
  }) : super.internal();

  final Kind kind;

  @override
  Override overrideWith(
    Stream<int> Function(GeneratorRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GeneratorProvider._internal(
        (ref) => create(ref as GeneratorRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        kind: kind,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<int> createElement() {
    return _GeneratorProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GeneratorProvider && other.kind == kind;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, kind.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GeneratorRef on AutoDisposeStreamProviderRef<int> {
  /// The parameter `kind` of this provider.
  Kind get kind;
}

class _GeneratorProviderElement extends AutoDisposeStreamProviderElement<int>
    with GeneratorRef {
  _GeneratorProviderElement(super.provider);

  @override
  Kind get kind => (origin as GeneratorProvider).kind;
}

String _$syncGeneratorHash() => r'45ca74fa6f8b49da2f9571a570ff5cb975ae2b5c';

/// See also [syncGenerator].
@ProviderFor(syncGenerator)
final syncGeneratorProvider = AutoDisposeProvider<Iterable<int>>.internal(
  syncGenerator,
  name: r'syncGeneratorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$syncGeneratorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SyncGeneratorRef = AutoDisposeProviderRef<Iterable<int>>;
String _$bodyHash() => r'6e92f0df14547998d0222f8dba08f1a68c14cd41';

/// See also [Body].
@ProviderFor(Body)
final bodyProvider = AutoDisposeAsyncNotifierProvider<Body, int>.internal(
  Body.new,
  name: r'bodyProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$bodyHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Body = AutoDisposeAsyncNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
