// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'missing.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$unknownParameterHash() => r'fce39bb0cab9775e29fff8857aaa045375912f87';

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

/// See also [unknownParameter].
@ProviderFor(unknownParameter)
const unknownParameterProvider = UnknownParameterFamily();

/// See also [unknownParameter].
class UnknownParameterFamily extends Family<int> {
  /// See also [unknownParameter].
  const UnknownParameterFamily();

  /// See also [unknownParameter].
  UnknownParameterProvider call(
    InvalidType m,
    List<InvalidType> all,
  ) {
    return UnknownParameterProvider(
      m,
      all,
    );
  }

  @override
  UnknownParameterProvider getProviderOverride(
    covariant UnknownParameterProvider provider,
  ) {
    return call(
      provider.m,
      provider.all,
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
  String? get name => r'unknownParameterProvider';
}

/// See also [unknownParameter].
class UnknownParameterProvider extends AutoDisposeProvider<int> {
  /// See also [unknownParameter].
  UnknownParameterProvider(
    InvalidType m,
    List<InvalidType> all,
  ) : this._internal(
          (ref) => unknownParameter(
            ref as UnknownParameterRef,
            m,
            all,
          ),
          from: unknownParameterProvider,
          name: r'unknownParameterProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$unknownParameterHash,
          dependencies: UnknownParameterFamily._dependencies,
          allTransitiveDependencies:
              UnknownParameterFamily._allTransitiveDependencies,
          m: m,
          all: all,
        );

  UnknownParameterProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.m,
    required this.all,
  }) : super.internal();

  final InvalidType m;
  final List<InvalidType> all;

  @override
  Override overrideWith(
    int Function(UnknownParameterRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UnknownParameterProvider._internal(
        (ref) => create(ref as UnknownParameterRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        m: m,
        all: all,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _UnknownParameterProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UnknownParameterProvider &&
        other.m == m &&
        other.all == all;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, m.hashCode);
    hash = _SystemHash.combine(hash, all.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UnknownParameterRef on AutoDisposeProviderRef<int> {
  /// The parameter `m` of this provider.
  InvalidType get m;

  /// The parameter `all` of this provider.
  List<InvalidType> get all;
}

class _UnknownParameterProviderElement extends AutoDisposeProviderElement<int>
    with UnknownParameterRef {
  _UnknownParameterProviderElement(super.provider);

  @override
  InvalidType get m => (origin as UnknownParameterProvider).m;
  @override
  List<InvalidType> get all => (origin as UnknownParameterProvider).all;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
