// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_constants.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$classConstantsHash() => r'98ead734a83b6a4ac45b9e844f8d473f3e103224';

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

abstract class _$ClassConstants extends BuildlessAutoDisposeNotifier<int> {
  late final int a;
  late final int b;

  int build(
    int a, {
    int b = 1,
  });
}

/// Annotations that are constants of the class itself.
///
/// Copied from [ClassConstants].
@ProviderFor(ClassConstants)
const classConstantsProvider = ClassConstantsFamily();

/// Annotations that are constants of the class itself.
///
/// Copied from [ClassConstants].
class ClassConstantsFamily extends Family<int> {
  /// Annotations that are constants of the class itself.
  ///
  /// Copied from [ClassConstants].
  const ClassConstantsFamily();

  /// Annotations that are constants of the class itself.
  ///
  /// Copied from [ClassConstants].
  ClassConstantsProvider call(
    int a, {
    int b = 1,
  }) {
    return ClassConstantsProvider(
      a,
      b: b,
    );
  }

  @override
  ClassConstantsProvider getProviderOverride(
    covariant ClassConstantsProvider provider,
  ) {
    return call(
      provider.a,
      b: provider.b,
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
  String? get name => r'classConstantsProvider';
}

/// Annotations that are constants of the class itself.
///
/// Copied from [ClassConstants].
class ClassConstantsProvider
    extends AutoDisposeNotifierProviderImpl<ClassConstants, int> {
  /// Annotations that are constants of the class itself.
  ///
  /// Copied from [ClassConstants].
  ClassConstantsProvider(
    int a, {
    int b = 1,
  }) : this._internal(
          () => ClassConstants()
            ..a = a
            ..b = b,
          from: classConstantsProvider,
          name: r'classConstantsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$classConstantsHash,
          dependencies: ClassConstantsFamily._dependencies,
          allTransitiveDependencies:
              ClassConstantsFamily._allTransitiveDependencies,
          a: a,
          b: b,
        );

  ClassConstantsProvider._internal(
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
  final int b;

  @override
  int runNotifierBuild(
    covariant ClassConstants notifier,
  ) {
    return notifier.build(
      a,
      b: b,
    );
  }

  @override
  Override overrideWith(ClassConstants Function() create) {
    return ProviderOverride(
      origin: this,
      override: ClassConstantsProvider._internal(
        () => create()
          ..a = a
          ..b = b,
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
  AutoDisposeNotifierProviderElement<ClassConstants, int> createElement() {
    return _ClassConstantsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ClassConstantsProvider && other.a == a && other.b == b;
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
mixin ClassConstantsRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  int get b;
}

class _ClassConstantsProviderElement
    extends AutoDisposeNotifierProviderElement<ClassConstants, int>
    with ClassConstantsRef {
  _ClassConstantsProviderElement(super.provider);

  @override
  int get a => (origin as ClassConstantsProvider).a;
  @override
  int get b => (origin as ClassConstantsProvider).b;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
