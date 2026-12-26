// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'docs.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Documented.

@ProviderFor(one)
final oneProvider = OneProvider._();

/// Documented.

final class OneProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Documented.
  OneProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'oneProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$oneHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return one(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$oneHash() => r'555efeb137cebbb9a095d7e411ca07e797a5d3fd';

/// Two lines with [one]
///
/// and `code`.

@ProviderFor(family)
final familyProvider = FamilyFamily._();

/// Two lines with [one]
///
/// and `code`.

final class FamilyProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Two lines with [one]
  ///
  /// and `code`.
  FamilyProvider._({
    required FamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'familyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$familyHash();

  @override
  String toString() {
    return r'familyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as int;
    return family(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyHash() => r'48088b2dd6455032cc7b388f0e728c3c2ca116ed';

/// Two lines with [one]
///
/// and `code`.

final class FamilyFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  FamilyFamily._()
    : super(
        retry: null,
        name: r'familyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Two lines with [one]
  ///
  /// and `code`.

  FamilyProvider call(int a) => FamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'familyProvider';
}
/** Block
 * comment
 */

@ProviderFor(block)
final blockProvider = BlockProvider._();

/** Block
 * comment
 */

final class BlockProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /** Block
 * comment
 */
  BlockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blockHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return block(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$blockHash() => r'8b66c4c77dccccba759f4767821f6c8fe3ac2425';

@ProviderFor(plain)
final plainProvider = PlainProvider._();

final class PlainProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  PlainProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plainProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plainHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return plain(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$plainHash() => r'a00451a009d2c175d240b378c02c36631ee57a70';

/// After the annotation.

@ProviderFor(after)
final afterProvider = AfterProvider._();

/// After the annotation.

final class AfterProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// After the annotation.
  AfterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'afterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$afterHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return after(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$afterHash() => r'66d6d3938db1c658e3ab3ef7c27dfbae1ae9132c';

/// On a class.

@ProviderFor(Documented)
final documentedProvider = DocumentedProvider._();

/// On a class.
final class DocumentedProvider extends $NotifierProvider<Documented, int> {
  /// On a class.
  DocumentedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'documentedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$documentedHash();

  @$internal
  @override
  Documented create() => Documented();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$documentedHash() => r'8a662ea64e72229b50b5f08e136b5beded328195';

/// On a class.

abstract class _$Documented extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// A family.
///   Indented.

@ProviderFor(DocumentedFamily)
final documentedFamilyProvider = DocumentedFamilyFamily._();

/// A family.
///   Indented.
final class DocumentedFamilyProvider
    extends $NotifierProvider<DocumentedFamily, int> {
  /// A family.
  ///   Indented.
  DocumentedFamilyProvider._({
    required DocumentedFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'documentedFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$documentedFamilyHash();

  @override
  String toString() {
    return r'documentedFamilyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DocumentedFamily create() => DocumentedFamily();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DocumentedFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$documentedFamilyHash() => r'c53fa17edfec068c9e31be57c70037b3af1dfe13';

/// A family.
///   Indented.

final class DocumentedFamilyFamily extends $Family
    with $ClassFamilyOverride<DocumentedFamily, int, int, int, int> {
  DocumentedFamilyFamily._()
    : super(
        retry: null,
        name: r'documentedFamilyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A family.
  ///   Indented.

  DocumentedFamilyProvider call(int a) =>
      DocumentedFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'documentedFamilyProvider';
}

/// A family.
///   Indented.

abstract class _$DocumentedFamily extends $Notifier<int> {
  late final _$args = ref.$arg as int;
  int get a => _$args;

  int build(int a);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
