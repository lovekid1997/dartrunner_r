// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'windows.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/**
 * One
 */

@ProviderFor(windows)
final windowsProvider = WindowsProvider._();

/**
 * One
 */

final class WindowsProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /**
 * One
 */
  WindowsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'windowsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$windowsHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return windows(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$windowsHash() => r'617343021b8122d3d52e4d85df90203dcbad0abb';

@ProviderFor(Inherited)
final inheritedProvider = InheritedProvider._();

final class InheritedProvider extends $AsyncNotifierProvider<Inherited, int> {
  InheritedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inheritedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inheritedHash();

  @$internal
  @override
  Inherited create() => Inherited();
}

String _$inheritedHash() => r'f5b16c016875970ddc661bc81e638b93a9cc902e';

abstract class _$Inherited extends $AsyncNotifier<int> {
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
