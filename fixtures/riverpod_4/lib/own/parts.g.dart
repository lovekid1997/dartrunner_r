// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(inLibrary)
final inLibraryProvider = InLibraryProvider._();

final class InLibraryProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  InLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inLibraryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inLibraryHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return inLibrary(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$inLibraryHash() => r'c003d96d45af6c67dd03793d81a9d8fcea7666fc';

@ProviderFor(InLibrary)
final inLibraryProvider = InLibraryProvider._();

final class InLibraryProvider extends $NotifierProvider<InLibrary, int> {
  InLibraryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inLibraryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inLibraryHash();

  @$internal
  @override
  InLibrary create() => InLibrary();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$inLibraryHash() => r'518332bf251060e289114687518d10d9793577c2';

abstract class _$InLibrary extends $Notifier<int> {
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

@ProviderFor(inPart)
final inPartProvider = InPartFamily._();

final class InPartProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  InPartProvider._({
    required InPartFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'inPartProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inPartHash();

  @override
  String toString() {
    return r'inPartProvider'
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
    return inPart(ref, argument);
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
    return other is InPartProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inPartHash() => r'026634596b2b445ba2bf040e969ce7bf13d255a3';

final class InPartFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  InPartFamily._()
    : super(
        retry: null,
        name: r'inPartProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InPartProvider call(int a) => InPartProvider._(argument: a, from: this);

  @override
  String toString() => r'inPartProvider';
}

@ProviderFor(InPart)
final inPartProvider = InPartProvider._();

final class InPartProvider extends $AsyncNotifierProvider<InPart, int> {
  InPartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inPartProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inPartHash();

  @$internal
  @override
  InPart create() => InPart();
}

String _$inPartHash() => r'583c82140fa6f7fc7c5aa229024c32371e4af22e';

abstract class _$InPart extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
