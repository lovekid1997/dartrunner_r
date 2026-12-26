// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependencies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(calc2)
final calc2Family = Calc2Family._();

final class Calc2Provider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  Calc2Provider._({
    required Calc2Family super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'calc2Family',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = myCountProvider;
  static final $allTransitiveDependencies1 = myCountFutureProvider;
  static final $allTransitiveDependencies2 = myCountStreamProvider;
  static final $allTransitiveDependencies3 = myCountProvider;
  static final $allTransitiveDependencies4 = myCountAsyncProvider;
  static final $allTransitiveDependencies5 = myCountStreamProvider;
  static final $allTransitiveDependencies6 = count2Family;
  static final $allTransitiveDependencies7 = countFuture2Family;
  static final $allTransitiveDependencies8 = countStream2Family;
  static final $allTransitiveDependencies9 = countNotifier2Family;
  static final $allTransitiveDependencies10 = countAsyncNotifier2Family;
  static final $allTransitiveDependencies11 = countStreamNotifier2Family;

  @override
  String debugGetCreateSourceHash() => _$calc2Hash();

  @override
  String toString() {
    return r'calc2Family'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as String;
    return calc2(ref, argument);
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
    return other is Calc2Provider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$calc2Hash() => r'ae1d601ff7cdda569255e8014bd5d8d1c178b3eb';

final class Calc2Family extends $Family
    with $FunctionalFamilyOverride<int, String> {
  Calc2Family._()
    : super(
        retry: null,
        name: r'calc2Family',
        dependencies: <ProviderOrFamily>[
          myCountProvider,
          myCountFutureProvider,
          myCountStreamProvider,
          myCountProvider,
          myCountAsyncProvider,
          myCountStreamProvider,
          count2Family,
          countFuture2Family,
          countStream2Family,
          countNotifier2Family,
          countAsyncNotifier2Family,
          countStreamNotifier2Family,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          Calc2Provider.$allTransitiveDependencies0,
          Calc2Provider.$allTransitiveDependencies1,
          Calc2Provider.$allTransitiveDependencies2,
          Calc2Provider.$allTransitiveDependencies3,
          Calc2Provider.$allTransitiveDependencies4,
          Calc2Provider.$allTransitiveDependencies5,
          Calc2Provider.$allTransitiveDependencies6,
          Calc2Provider.$allTransitiveDependencies7,
          Calc2Provider.$allTransitiveDependencies8,
          Calc2Provider.$allTransitiveDependencies9,
          Calc2Provider.$allTransitiveDependencies10,
          Calc2Provider.$allTransitiveDependencies11,
        },
        isAutoDispose: true,
      );

  Calc2Provider call(String id) => Calc2Provider._(argument: id, from: this);

  @override
  String toString() => r'calc2Family';
}
