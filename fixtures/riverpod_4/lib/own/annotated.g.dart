// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'annotated.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All kinds of annotations.

@ProviderFor(everything)
@Deprecated('old')
@info
@Info('a \' b', model: Model(2), kinds: {Kind.a, Kind.b})
@Info.named(type: List<int>)
@Info.empty
@meta.experimental
@deprecated
final everythingProvider = EverythingProvider._();

/// All kinds of annotations.

@Deprecated('old')
@info
@Info('a \' b', model: Model(2), kinds: {Kind.a, Kind.b})
@Info.named(type: List<int>)
@Info.empty
@meta.experimental
@deprecated
final class EverythingProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// All kinds of annotations.
  EverythingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'everythingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$everythingHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return everything(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$everythingHash() => r'476d90699cf9016ca012d78f09804a3955be86e1';

@ProviderFor(custom)
final customName = CustomFamily._();

final class CustomProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  CustomProvider._({
    required CustomFamily super.from,
    required (int, {int? b}) super.argument,
  }) : super(
         retry: retry,
         name: r'customName',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customHash();

  @override
  String toString() {
    return r'customName'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as (int, {int? b});
    return custom(ref, argument.$1, b: argument.b);
  }

  @override
  bool operator ==(Object other) {
    return other is CustomProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customHash() => r'13820b71f1cd1f722a3995897ab4ece1867d6e5b';

final class CustomFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, (int, {int? b})> {
  CustomFamily._()
    : super(
        retry: retry,
        name: r'customName',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CustomProvider call(
    @meta.visibleForTesting int a, {
    @Deprecated('x') @info int? b,
  }) => CustomProvider._(argument: (a, b: b), from: this);

  @override
  String toString() => r'customName';
}

@ProviderFor(CustomNotifier)
@Info(_private)
final my$Name = CustomNotifierProvider._();

@Info(_private)
final class CustomNotifierProvider
    extends $NotifierProvider<CustomNotifier, int> {
  CustomNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: retry,
        name: r'my$Name',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customNotifierHash();

  @$internal
  @override
  CustomNotifier create() => CustomNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$customNotifierHash() => r'c5c8d4986e639593a434c40865ec051ab8a94f6b';

@Info(_private)
abstract class _$CustomNotifier extends $Notifier<int> {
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

@ProviderFor(MyNotifierNotifier)
@Info('family')
final myNotifierProvider = MyNotifierNotifierFamily._();

@Info('family')
final class MyNotifierNotifierProvider
    extends $NotifierProvider<MyNotifierNotifier, void> {
  MyNotifierNotifierProvider._({
    required MyNotifierNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'myNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myNotifierNotifierHash();

  @override
  String toString() {
    return r'myNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MyNotifierNotifier create() => MyNotifierNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MyNotifierNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myNotifierNotifierHash() =>
    r'2285b7ed30fb877ec9bb7203e9b6cde7386806f7';

@Info('family')
final class MyNotifierNotifierFamily extends $Family
    with $ClassFamilyOverride<MyNotifierNotifier, void, void, void, int> {
  MyNotifierNotifierFamily._()
    : super(
        retry: null,
        name: r'myNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  @Info('family')
  MyNotifierNotifierProvider call(int a) =>
      MyNotifierNotifierProvider._(argument: a, from: this);

  @override
  String toString() => r'myNotifierProvider';
}

@Info('family')
abstract class _$MyNotifierNotifier extends $Notifier<void> {
  late final _$args = ref.$arg as int;
  int get a => _$args;

  void build(int a);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(Nothing)
final nothingProvider = NothingProvider._();

final class NothingProvider extends $NotifierProvider<Nothing, void> {
  NothingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nothingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nothingHash();

  @$internal
  @override
  Nothing create() => Nothing();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$nothingHash() => r'ec66979f56f45ebe129660c81408ddef0a729aa5';

abstract class _$Nothing extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NothingLater)
final nothingLaterProvider = NothingLaterProvider._();

final class NothingLaterProvider
    extends $AsyncNotifierProvider<NothingLater, void> {
  NothingLaterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nothingLaterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nothingLaterHash();

  @$internal
  @override
  NothingLater create() => NothingLater();
}

String _$nothingLaterHash() => r'6de7a717c81286f3967a43d988a3af39b32fb3af';

abstract class _$NothingLater extends $AsyncNotifier<void> {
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

@ProviderFor(scoped)
final scopedProvider = ScopedProvider._();

final class ScopedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  ScopedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$scopedHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return scoped(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$scopedHash() => r'82946013a1ce6105dc09a60b77486dd6ba5640c1';

@ProviderFor(scopedFamily)
final scopedFamilyProvider = ScopedFamilyFamily._();

final class ScopedFamilyProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  ScopedFamilyProvider._({
    required ScopedFamilyFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'scopedFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$scopedFamilyHash();

  @override
  String toString() {
    return r'scopedFamilyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as String;
    return scopedFamily(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ScopedFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$scopedFamilyHash() => r'deadc769d044c6e3e21ce10edb7e5172861579cf';

final class ScopedFamilyFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, String> {
  ScopedFamilyFamily._()
    : super(
        retry: null,
        name: r'scopedFamilyProvider',
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
        isAutoDispose: true,
      );

  ScopedFamilyProvider call(String a) =>
      ScopedFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'scopedFamilyProvider';
}

@ProviderFor(Scoped)
final scopedProvider = ScopedProvider._();

final class ScopedProvider extends $NotifierProvider<Scoped, int> {
  ScopedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$scopedHash();

  @$internal
  @override
  Scoped create() => Scoped();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$scopedHash() => r'c15f3f8770a3b191d38fb20c0373738007e21f70';

abstract class _$Scoped extends $Notifier<int> {
  int build() => throw MissingScopeException(ref);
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

@ProviderFor(ScopedFamily)
final scopedFamilyProvider = ScopedFamilyFamily._();

final class ScopedFamilyProvider
    extends $StreamNotifierProvider<ScopedFamily, int> {
  ScopedFamilyProvider._({
    required ScopedFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'scopedFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$scopedFamilyHash();

  @override
  String toString() {
    return r'scopedFamilyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ScopedFamily create() => ScopedFamily();

  @override
  bool operator ==(Object other) {
    return other is ScopedFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$scopedFamilyHash() => r'03d91ae733c08e0a2055abe102f9b01b149a30b0';

final class ScopedFamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          ScopedFamily,
          AsyncValue<int>,
          int,
          Stream<int>,
          int
        > {
  ScopedFamilyFamily._()
    : super(
        retry: null,
        name: r'scopedFamilyProvider',
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
        isAutoDispose: true,
      );

  ScopedFamilyProvider call(int id) =>
      ScopedFamilyProvider._(argument: id, from: this);

  @override
  String toString() => r'scopedFamilyProvider';
}

abstract class _$ScopedFamily extends $StreamNotifier<int> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  Stream<int> build(int id) => throw MissingScopeException(ref);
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

@ProviderFor(nullDependencies)
final nullDependenciesProvider = NullDependenciesProvider._();

final class NullDependenciesProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  NullDependenciesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nullDependenciesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nullDependenciesHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return nullDependencies(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$nullDependenciesHash() => r'0dcac100e35f63394169268ce4ede5387bf85a77';
