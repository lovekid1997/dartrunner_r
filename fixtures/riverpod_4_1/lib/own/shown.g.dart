// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shown.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(shown)
final shownProvider = ShownProvider._();

final class ShownProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ShownProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shownProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shownHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return shown(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$shownHash() => r'9a99d0e7a000b5ee81767626c10f739a1fef89fb';
