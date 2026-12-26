// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'names.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_private)
final my_PrivateProvider = _PrivateProvider._();

final class _PrivateProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  _PrivateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'my_PrivateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_privateHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return _private(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$_privateHash() => r'191562d98a378802234e0252e7fe24d9b889d1a7';

@ProviderFor(_privateFamily2)
final _privateFamily2Family = _PrivateFamily2Family._();

final class _PrivateFamily2Provider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  _PrivateFamily2Provider._({
    required _PrivateFamily2Family super.from,
    required (int, {String? b}) super.argument,
  }) : super(
         retry: null,
         name: r'_privateFamily2Family',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = my_PrivateProvider;
  static final $allTransitiveDependencies1 = _privateFamilyFamily;
  static final $allTransitiveDependencies2 = uPPERFamily;
  static final $allTransitiveDependencies3 = myNamed_Provider;

  @override
  String debugGetCreateSourceHash() => _$_privateFamily2Hash();

  @override
  String toString() {
    return r'_privateFamily2Family'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as (int, {String? b});
    return _privateFamily2(ref, argument.$1, b: argument.b);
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
    return other is _PrivateFamily2Provider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_privateFamily2Hash() => r'eec00df1f21aebbf85a3cfdb08a0a535ea1e56ea';

final class _PrivateFamily2Family extends $Family
    with $FunctionalFamilyOverride<int, (int, {String? b})> {
  _PrivateFamily2Family._()
    : super(
        retry: null,
        name: r'_privateFamily2Family',
        dependencies: <ProviderOrFamily>[
          my_PrivateProvider,
          _privateFamilyFamily,
          uPPERFamily,
          myNamed_Provider,
        ],
        $allTransitiveDependencies: <ProviderOrFamily>{
          _PrivateFamily2Provider.$allTransitiveDependencies0,
          _PrivateFamily2Provider.$allTransitiveDependencies1,
          _PrivateFamily2Provider.$allTransitiveDependencies2,
          _PrivateFamily2Provider.$allTransitiveDependencies3,
        },
        isAutoDispose: true,
      );

  _PrivateFamily2Provider call(int a, {String? b}) =>
      _PrivateFamily2Provider._(argument: (a, b: b), from: this);

  @override
  String toString() => r'_privateFamily2Family';
}

@ProviderFor(_privateFamily)
final _privateFamilyFamily = _PrivateFamilyFamily._();

final class _PrivateFamilyProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  _PrivateFamilyProvider._({
    required _PrivateFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'_privateFamilyFamily',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$_privateFamilyHash();

  @override
  String toString() {
    return r'_privateFamilyFamily'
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
    return _privateFamily(ref, argument);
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
    return other is _PrivateFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_privateFamilyHash() => r'be02a3a4862db005f0024327c9e09aeffd702d31';

final class _PrivateFamilyFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  _PrivateFamilyFamily._()
    : super(
        retry: null,
        name: r'_privateFamilyFamily',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  _PrivateFamilyProvider call(int a) =>
      _PrivateFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'_privateFamilyFamily';
}

@ProviderFor(UPPER)
final uPPERFamily = UPPERFamily._();

final class UPPERProvider extends $NotifierProvider<UPPER, int> {
  UPPERProvider._({
    required UPPERFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'uPPERFamily',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$uPPERHash();

  @override
  String toString() {
    return r'uPPERFamily'
        ''
        '($argument)';
  }

  @$internal
  @override
  UPPER create() => UPPER();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UPPERProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$uPPERHash() => r'e45f142a058b193e96e0004a773ba9f70555d7a8';

final class UPPERFamily extends $Family
    with $ClassFamilyOverride<UPPER, int, int, int, int> {
  UPPERFamily._()
    : super(
        retry: null,
        name: r'uPPERFamily',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UPPERProvider call([int a = 1]) => UPPERProvider._(argument: a, from: this);

  @override
  String toString() => r'uPPERFamily';
}

abstract class _$UPPER extends $Notifier<int> {
  late final _$args = ref.$arg as int;
  int get a => _$args;

  int build([int a = 1]);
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

@ProviderFor(Named_)
final myNamed_Provider = Named_Provider._();

final class Named_Provider extends $StreamNotifierProvider<Named_, String> {
  Named_Provider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myNamed_Provider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$named_Hash();

  @$internal
  @override
  Named_ create() => Named_();
}

String _$named_Hash() => r'89724344effb4ae47926373064abdbf4a1902298';

abstract class _$Named_ extends $StreamNotifier<String> {
  Stream<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String>, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String>, String>,
              AsyncValue<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(_Hidden)
final my_HiddenProvider = _HiddenProvider._();

final class _HiddenProvider extends $NotifierProvider<_Hidden, int> {
  _HiddenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'my_HiddenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_hiddenHash();

  @$internal
  @override
  _Hidden create() => _Hidden();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$_hiddenHash() => r'2af210aaa7c0186d30e9ed4d0774424208eafa9e';

abstract class _$Hidden extends $Notifier<int> {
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

@ProviderFor(_HiddenFamily)
final _hiddenFamilyFamily = _HiddenFamilyFamily._();

final class _HiddenFamilyProvider
    extends $AsyncNotifierProvider<_HiddenFamily, int> {
  _HiddenFamilyProvider._({
    required _HiddenFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'_hiddenFamilyFamily',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$_hiddenFamilyHash();

  @override
  String toString() {
    return r'_hiddenFamilyFamily'
        ''
        '($argument)';
  }

  @$internal
  @override
  _HiddenFamily create() => _HiddenFamily();

  @override
  bool operator ==(Object other) {
    return other is _HiddenFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$_hiddenFamilyHash() => r'dce725940204ee5f0a9b39d07a738ac3627863f3';

final class _HiddenFamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          _HiddenFamily,
          AsyncValue<int>,
          int,
          FutureOr<int>,
          int
        > {
  _HiddenFamilyFamily._()
    : super(
        retry: null,
        name: r'_hiddenFamilyFamily',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  _HiddenFamilyProvider call(int a) =>
      _HiddenFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'_hiddenFamilyFamily';
}

abstract class _$HiddenFamily extends $AsyncNotifier<int> {
  late final _$args = ref.$arg as int;
  int get a => _$args;

  FutureOr<int> build(int a);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
