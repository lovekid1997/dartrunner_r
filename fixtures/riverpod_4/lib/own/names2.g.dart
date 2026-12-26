// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'names2.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(elsewhere)
final elsewhereProvider = ElsewhereProvider._();

final class ElsewhereProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ElsewhereProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'elsewhereProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$elsewhereHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return elsewhere(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$elsewhereHash() => r'57609e1ee5a032bef0858965577b84a6fec03387';

@ProviderFor(Elsewhere)
final elsewhereProvider = ElsewhereFamily._();

final class ElsewhereProvider extends $NotifierProvider<Elsewhere, int> {
  ElsewhereProvider._({
    required ElsewhereFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'elsewhereProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = elsewhereProvider;

  @override
  String debugGetCreateSourceHash() => _$elsewhereHash();

  @override
  String toString() {
    return r'elsewhereProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Elsewhere create() => Elsewhere();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ElsewhereProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$elsewhereHash() => r'917a78b10ded41ef3380371456aae97d36122987';

final class ElsewhereFamily extends $Family
    with $ClassFamilyOverride<Elsewhere, int, int, int, String> {
  ElsewhereFamily._()
    : super(
        retry: null,
        name: r'elsewhereProvider',
        dependencies: <ProviderOrFamily>[elsewhereProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          ElsewhereProvider.$allTransitiveDependencies0,
        ],
        isAutoDispose: true,
      );

  ElsewhereProvider call(String s) =>
      ElsewhereProvider._(argument: s, from: this);

  @override
  String toString() => r'elsewhereProvider';
}

abstract class _$Elsewhere extends $Notifier<int> {
  late final _$args = ref.$arg as String;
  String get s => _$args;

  int build(String s);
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
