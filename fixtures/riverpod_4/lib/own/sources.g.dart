// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sources.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Modifiers)
final modifiersProvider = ModifiersProvider._();

final class ModifiersProvider extends $NotifierProvider<Modifiers, int> {
  ModifiersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modifiersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modifiersHash();

  @$internal
  @override
  Modifiers create() => Modifiers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$modifiersHash() => r'be644d38765cc5caa9610d9f8e0c7a5e4322f71d';

abstract class _$Modifiers extends $Notifier<int> {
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

/**/

@ProviderFor(empty)
final emptyProvider = EmptyProvider._();

/**/

final class EmptyProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /**/
  EmptyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'emptyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$emptyHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return empty(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$emptyHash() => r'6d0602c4928af192384332d1dd3665ce084249b9';

@ProviderFor(exported)
final exportedProvider = ExportedProvider._();

final class ExportedProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  ExportedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportedHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return exported(ref);
  }
}

String _$exportedHash() => r'5ccb9a3cde17bcf159d6a75eb0890a0b7183bdcc';
