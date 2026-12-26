// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'names2.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$elsewhereHash() => r'57609e1ee5a032bef0858965577b84a6fec03387';

/// See also [elsewhere].
@ProviderFor(elsewhere)
final elsewhereProvider = AutoDisposeProvider<int>.internal(
  elsewhere,
  name: r'elsewhereProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$elsewhereHash,
  dependencies: const <ProviderOrFamily>[],
  allTransitiveDependencies: const <ProviderOrFamily>{},
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ElsewhereRef = AutoDisposeProviderRef<int>;
String _$elsewhereHash() => r'917a78b10ded41ef3380371456aae97d36122987';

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

abstract class _$Elsewhere extends BuildlessAutoDisposeNotifier<int> {
  late final String s;

  int build(
    String s,
  );
}

/// See also [Elsewhere].
@ProviderFor(Elsewhere)
const elsewhereProvider = ElsewhereFamily();

/// See also [Elsewhere].
class ElsewhereFamily extends Family<int> {
  /// See also [Elsewhere].
  const ElsewhereFamily();

  /// See also [Elsewhere].
  ElsewhereProvider call(
    String s,
  ) {
    return ElsewhereProvider(
      s,
    );
  }

  @override
  ElsewhereProvider getProviderOverride(
    covariant ElsewhereProvider provider,
  ) {
    return call(
      provider.s,
    );
  }

  static final Iterable<ProviderOrFamily> _dependencies = <ProviderOrFamily>[
    elsewhereProvider
  ];

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static final Iterable<ProviderOrFamily> _allTransitiveDependencies =
      <ProviderOrFamily>{
    elsewhereProvider,
    ...?elsewhereProvider.allTransitiveDependencies
  };

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'elsewhereProvider';
}

/// See also [Elsewhere].
class ElsewhereProvider
    extends AutoDisposeNotifierProviderImpl<Elsewhere, int> {
  /// See also [Elsewhere].
  ElsewhereProvider(
    String s,
  ) : this._internal(
          () => Elsewhere()..s = s,
          from: elsewhereProvider,
          name: r'elsewhereProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$elsewhereHash,
          dependencies: ElsewhereFamily._dependencies,
          allTransitiveDependencies: ElsewhereFamily._allTransitiveDependencies,
          s: s,
        );

  ElsewhereProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.s,
  }) : super.internal();

  final String s;

  @override
  int runNotifierBuild(
    covariant Elsewhere notifier,
  ) {
    return notifier.build(
      s,
    );
  }

  @override
  Override overrideWith(Elsewhere Function() create) {
    return ProviderOverride(
      origin: this,
      override: ElsewhereProvider._internal(
        () => create()..s = s,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        s: s,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<Elsewhere, int> createElement() {
    return _ElsewhereProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ElsewhereProvider && other.s == s;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, s.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ElsewhereRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `s` of this provider.
  String get s;
}

class _ElsewhereProviderElement
    extends AutoDisposeNotifierProviderElement<Elsewhere, int>
    with ElsewhereRef {
  _ElsewhereProviderElement(super.provider);

  @override
  String get s => (origin as ElsewhereProvider).s;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
