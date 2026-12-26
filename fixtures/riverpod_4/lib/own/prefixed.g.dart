// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prefixed.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(prefixed)
final prefixedProvider = PrefixedProvider._();

final class PrefixedProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  PrefixedProvider._()
    : super(
        from: null,
        argument: null,
        retry: p.retry,
        name: r'prefixedProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[scopedFamilyProvider, localProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          PrefixedProvider.$allTransitiveDependencies0,
          PrefixedProvider.$allTransitiveDependencies1,
        ],
      );

  static final $allTransitiveDependencies0 = scopedFamilyProvider;
  static final $allTransitiveDependencies1 = localProvider;

  @override
  String debugGetCreateSourceHash() => _$prefixedHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return prefixed(ref);
  }
}

String _$prefixedHash() => r'006161c7aa48bcca9f8c39bde7f1e4b368376775';

@ProviderFor(Local)
final localProvider = LocalProvider._();

final class LocalProvider extends $NotifierProvider<Local, int> {
  LocalProvider._()
    : super(
        from: null,
        argument: null,
        retry: Retries.never,
        name: r'localProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$localHash();

  @$internal
  @override
  Local create() => Local();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$localHash() => r'00df418c5c12987e384bf32e042fc5a682ab817c';

abstract class _$Local extends $Notifier<int> {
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
