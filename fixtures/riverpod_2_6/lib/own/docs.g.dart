// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'docs.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$oneHash() => r'555efeb137cebbb9a095d7e411ca07e797a5d3fd';

/// Documented.
///
/// Copied from [one].
@ProviderFor(one)
final oneProvider = AutoDisposeProvider<int>.internal(
  one,
  name: r'oneProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$oneHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef OneRef = AutoDisposeProviderRef<int>;
String _$familyHash() => r'48088b2dd6455032cc7b388f0e728c3c2ca116ed';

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

/// Two lines with [one]
///
/// and `code`.
///
/// Copied from [family].
@ProviderFor(family)
const familyProvider = FamilyFamily();

/// Two lines with [one]
///
/// and `code`.
///
/// Copied from [family].
class FamilyFamily extends Family<int> {
  /// Two lines with [one]
  ///
  /// and `code`.
  ///
  /// Copied from [family].
  const FamilyFamily();

  /// Two lines with [one]
  ///
  /// and `code`.
  ///
  /// Copied from [family].
  FamilyProvider call(
    int a,
  ) {
    return FamilyProvider(
      a,
    );
  }

  @override
  FamilyProvider getProviderOverride(
    covariant FamilyProvider provider,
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
  String? get name => r'familyProvider';
}

/// Two lines with [one]
///
/// and `code`.
///
/// Copied from [family].
class FamilyProvider extends AutoDisposeProvider<int> {
  /// Two lines with [one]
  ///
  /// and `code`.
  ///
  /// Copied from [family].
  FamilyProvider(
    int a,
  ) : this._internal(
          (ref) => family(
            ref as FamilyRef,
            a,
          ),
          from: familyProvider,
          name: r'familyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$familyHash,
          dependencies: FamilyFamily._dependencies,
          allTransitiveDependencies: FamilyFamily._allTransitiveDependencies,
          a: a,
        );

  FamilyProvider._internal(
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
    int Function(FamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FamilyProvider._internal(
        (ref) => create(ref as FamilyRef),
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
    return _FamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyProvider && other.a == a;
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
mixin FamilyRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _FamilyProviderElement extends AutoDisposeProviderElement<int>
    with FamilyRef {
  _FamilyProviderElement(super.provider);

  @override
  int get a => (origin as FamilyProvider).a;
}

String _$blockHash() => r'8b66c4c77dccccba759f4767821f6c8fe3ac2425';
/** Block
 * comment
 */
///
/// Copied from [block].
@ProviderFor(block)
final blockProvider = AutoDisposeProvider<int>.internal(
  block,
  name: r'blockProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$blockHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef BlockRef = AutoDisposeProviderRef<int>;
String _$plainHash() => r'a00451a009d2c175d240b378c02c36631ee57a70';

/// See also [plain].
@ProviderFor(plain)
final plainProvider = AutoDisposeProvider<int>.internal(
  plain,
  name: r'plainProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$plainHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PlainRef = AutoDisposeProviderRef<int>;
String _$afterHash() => r'66d6d3938db1c658e3ab3ef7c27dfbae1ae9132c';

/// After the annotation.
///
/// Copied from [after].
@ProviderFor(after)
final afterProvider = AutoDisposeProvider<int>.internal(
  after,
  name: r'afterProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$afterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AfterRef = AutoDisposeProviderRef<int>;
String _$documentedHash() => r'8a662ea64e72229b50b5f08e136b5beded328195';

/// On a class.
///
/// Copied from [Documented].
@ProviderFor(Documented)
final documentedProvider =
    AutoDisposeNotifierProvider<Documented, int>.internal(
  Documented.new,
  name: r'documentedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$documentedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Documented = AutoDisposeNotifier<int>;
String _$documentedFamilyHash() => r'c53fa17edfec068c9e31be57c70037b3af1dfe13';

abstract class _$DocumentedFamily extends BuildlessAutoDisposeNotifier<int> {
  late final int a;

  int build(
    int a,
  );
}

/// A family.
///   Indented.
///
/// Copied from [DocumentedFamily].
@ProviderFor(DocumentedFamily)
const documentedFamilyProvider = DocumentedFamilyFamily();

/// A family.
///   Indented.
///
/// Copied from [DocumentedFamily].
class DocumentedFamilyFamily extends Family<int> {
  /// A family.
  ///   Indented.
  ///
  /// Copied from [DocumentedFamily].
  const DocumentedFamilyFamily();

  /// A family.
  ///   Indented.
  ///
  /// Copied from [DocumentedFamily].
  DocumentedFamilyProvider call(
    int a,
  ) {
    return DocumentedFamilyProvider(
      a,
    );
  }

  @override
  DocumentedFamilyProvider getProviderOverride(
    covariant DocumentedFamilyProvider provider,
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
  String? get name => r'documentedFamilyProvider';
}

/// A family.
///   Indented.
///
/// Copied from [DocumentedFamily].
class DocumentedFamilyProvider
    extends AutoDisposeNotifierProviderImpl<DocumentedFamily, int> {
  /// A family.
  ///   Indented.
  ///
  /// Copied from [DocumentedFamily].
  DocumentedFamilyProvider(
    int a,
  ) : this._internal(
          () => DocumentedFamily()..a = a,
          from: documentedFamilyProvider,
          name: r'documentedFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$documentedFamilyHash,
          dependencies: DocumentedFamilyFamily._dependencies,
          allTransitiveDependencies:
              DocumentedFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  DocumentedFamilyProvider._internal(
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
    covariant DocumentedFamily notifier,
  ) {
    return notifier.build(
      a,
    );
  }

  @override
  Override overrideWith(DocumentedFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: DocumentedFamilyProvider._internal(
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
  AutoDisposeNotifierProviderElement<DocumentedFamily, int> createElement() {
    return _DocumentedFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DocumentedFamilyProvider && other.a == a;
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
mixin DocumentedFamilyRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _DocumentedFamilyProviderElement
    extends AutoDisposeNotifierProviderElement<DocumentedFamily, int>
    with DocumentedFamilyRef {
  _DocumentedFamilyProviderElement(super.provider);

  @override
  int get a => (origin as DocumentedFamilyProvider).a;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
