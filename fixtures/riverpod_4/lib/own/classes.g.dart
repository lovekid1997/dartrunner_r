// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WithMembers)
final withMembersProvider = WithMembersProvider._();

final class WithMembersProvider extends $NotifierProvider<WithMembers, int> {
  WithMembersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'withMembersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$withMembersHash();

  @$internal
  @override
  WithMembers create() => WithMembers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$withMembersHash() => r'159f3ab404f3bb41233f1b01d1c4763e96129006';

abstract class _$WithMembers extends $Notifier<int> {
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

@ProviderFor(OptionalConstructor)
final optionalConstructorProvider = OptionalConstructorFamily._();

final class OptionalConstructorProvider
    extends $NotifierProvider<OptionalConstructor, int> {
  OptionalConstructorProvider._({
    required OptionalConstructorFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'optionalConstructorProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$optionalConstructorHash();

  @override
  String toString() {
    return r'optionalConstructorProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OptionalConstructor create() => OptionalConstructor();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OptionalConstructorProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$optionalConstructorHash() =>
    r'225b2eeed9557961d3ff70ecb01d49c51f85c9f2';

final class OptionalConstructorFamily extends $Family
    with $ClassFamilyOverride<OptionalConstructor, int, int, int, int> {
  OptionalConstructorFamily._()
    : super(
        retry: null,
        name: r'optionalConstructorProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OptionalConstructorProvider call(int x) =>
      OptionalConstructorProvider._(argument: x, from: this);

  @override
  String toString() => r'optionalConstructorProvider';
}

abstract class _$OptionalConstructor extends $Notifier<int> {
  late final _$args = ref.$arg as int;
  int get x => _$args;

  int build(int x);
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

@ProviderFor(FinalClass)
final finalClassProvider = FinalClassProvider._();

final class FinalClassProvider extends $NotifierProvider<FinalClass, int> {
  FinalClassProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'finalClassProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$finalClassHash();

  @$internal
  @override
  FinalClass create() => FinalClass();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$finalClassHash() => r'4f0438e5702106a6f340ed0e204c94b032227a94';

abstract class _$FinalClass extends $Notifier<int> {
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

@ProviderFor(BaseClass)
final baseClassProvider = BaseClassProvider._();

final class BaseClassProvider extends $NotifierProvider<BaseClass, int> {
  BaseClassProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'baseClassProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$baseClassHash();

  @$internal
  @override
  BaseClass create() => BaseClass();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$baseClassHash() => r'bfeecd2768ffdc98afaa13417f77ebab3f31d041';

abstract class _$BaseClass extends $Notifier<int> {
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

@ProviderFor(LegacyRef)
final legacyRefProvider = LegacyRefProvider._();

final class LegacyRefProvider extends $AsyncNotifierProvider<LegacyRef, void> {
  LegacyRefProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'legacyRefProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$legacyRefHash();

  @$internal
  @override
  LegacyRef create() => LegacyRef();
}

String _$legacyRefHash() => r'6bf3d0c1fa85e563528d01259459446edd7043e2';

abstract class _$LegacyRef extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(refType)
final refTypeProvider = RefTypeProvider._();

final class RefTypeProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  RefTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refTypeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refTypeHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return refType(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$refTypeHash() => r'a233a9ddba63d98332014a1d51a73e243f571006';

@ProviderFor(untypedRef)
final untypedRefProvider = UntypedRefProvider._();

final class UntypedRefProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  UntypedRefProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'untypedRefProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$untypedRefHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return untypedRef(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$untypedRefHash() => r'e58f4e0314c66c7b86bc61885ab32bbfed201dda';

@ProviderFor(dynamicRef)
final dynamicRefProvider = DynamicRefFamily._();

final class DynamicRefProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  DynamicRefProvider._({
    required DynamicRefFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'dynamicRefProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dynamicRefHash();

  @override
  String toString() {
    return r'dynamicRefProvider'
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
    return dynamicRef(ref, argument);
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
    return other is DynamicRefProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dynamicRefHash() => r'379d0affa4b7f3b1ecc89f2fa9e0160aa7eaf031';

final class DynamicRefFamily extends $Family
    with $FunctionalFamilyOverride<int, int> {
  DynamicRefFamily._()
    : super(
        retry: null,
        name: r'dynamicRefProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DynamicRefProvider call(int a) =>
      DynamicRefProvider._(argument: a, from: this);

  @override
  String toString() => r'dynamicRefProvider';
}
