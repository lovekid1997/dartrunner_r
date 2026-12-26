// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stripped.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FetchUser)
final myUserProvider = FetchUserProvider._();

final class FetchUserProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  FetchUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myUserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchUserHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return FetchUser(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$fetchUserHash() => r'24c56b00481c1699302ddd983b97e505e42d401b';

@ProviderFor(CounterController)
final counterFamily = CounterControllerFamily._();

final class CounterControllerProvider
    extends $NotifierProvider<CounterController, int> {
  CounterControllerProvider._({
    required CounterControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'counterFamily',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = myUserProvider;
  static final $allTransitiveDependencies1 = myProvider;

  @override
  String debugGetCreateSourceHash() => _$counterControllerHash();

  @override
  String toString() {
    return r'counterFamily'
        ''
        '($argument)';
  }

  @$internal
  @override
  CounterController create() => CounterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CounterControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$counterControllerHash() => r'9996712c90dd671000e983dc203f7d50d8cc0706';

final class CounterControllerFamily extends $Family
    with $ClassFamilyOverride<CounterController, int, int, int, int> {
  CounterControllerFamily._()
    : super(
        retry: null,
        name: r'counterFamily',
        dependencies: <ProviderOrFamily>[myUserProvider, myProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          CounterControllerProvider.$allTransitiveDependencies0,
          CounterControllerProvider.$allTransitiveDependencies1,
        ],
        isAutoDispose: true,
      );

  CounterControllerProvider call(int id) =>
      CounterControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'counterFamily';
}

abstract class _$CounterController extends $Notifier<int> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  int build(int id);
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

@ProviderFor(FetchController)
final myProvider = FetchControllerProvider._();

final class FetchControllerProvider
    extends $NotifierProvider<FetchController, int> {
  FetchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$fetchControllerHash();

  @$internal
  @override
  FetchController create() => FetchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$fetchControllerHash() => r'e7b4e707bb957466eb6c4517e2810a023005a98f';

abstract class _$FetchController extends $Notifier<int> {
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

@ProviderFor(_PrivateNotifier)
final my_PrivateProvider = _PrivateNotifierProvider._();

final class _PrivateNotifierProvider
    extends $NotifierProvider<_PrivateNotifier, int> {
  _PrivateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'my_PrivateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_privateNotifierHash();

  @$internal
  @override
  _PrivateNotifier create() => _PrivateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$_privateNotifierHash() => r'e0ad5f7ec87a5b4d2f47c7e2ff394cc020e0862c';

abstract class _$PrivateNotifier extends $Notifier<int> {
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
