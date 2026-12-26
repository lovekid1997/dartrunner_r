// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generics.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(plain)
final plainProvider = PlainFamily._();

final class PlainProvider<T> extends $FunctionalProvider<T, T, T>
    with $Provider<T> {
  PlainProvider._({required PlainFamily super.from})
    : super(
        argument: null,
        retry: null,
        name: r'plainProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plainHash();

  @override
  String toString() {
    return r'plainProvider'
        '<${T}>'
        '()';
  }

  @$internal
  @override
  $ProviderElement<T> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  T create(Ref ref) {
    return plain<T>(ref);
  }

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(T value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<T>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PlainProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$plainHash() => r'801c124e1ee5158cc67a5701c536535d6014a147';

final class PlainFamily extends $Family {
  PlainFamily._()
    : super(
        retry: null,
        name: r'plainProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlainProvider<T> call<T>() => PlainProvider<T>._(from: this);

  @override
  String toString() => r'plainProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(T Function<T>(Ref ref) create) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as PlainProvider;
      return provider._captureGenerics(<T>() {
        provider as PlainProvider<T>;
        return provider.$view(create: create<T>).$createElement(pointer);
      });
    },
  );
}

@ProviderFor(bounded)
final boundedProvider = BoundedFamily._();

final class BoundedProvider<T extends num, B extends m.Model?>
    extends $FunctionalProvider<AsyncValue<List<T>>, List<T>, FutureOr<List<T>>>
    with $FutureModifier<List<T>>, $FutureProvider<List<T>> {
  BoundedProvider._({
    required BoundedFamily super.from,
    required (T, {B? b, int c}) super.argument,
  }) : super(
         retry: null,
         name: r'boundedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$boundedHash();

  @override
  String toString() {
    return r'boundedProvider'
        '<${T}, ${B}>'
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<T>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<T>> create(Ref ref) {
    final argument = this.argument as (T, {B? b, int c});
    return bounded<T, B>(ref, argument.$1, b: argument.b, c: argument.c);
  }

  $R _captureGenerics<$R>($R Function<T extends num, B extends m.Model?>() cb) {
    return cb<T, B>();
  }

  @override
  bool operator ==(Object other) {
    return other is BoundedProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$boundedHash() => r'ec480870165ec5d661c6f555c0341ab2c3cac0e3';

final class BoundedFamily extends $Family {
  BoundedFamily._()
    : super(
        retry: null,
        name: r'boundedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BoundedProvider<T, B> call<T extends num, B extends m.Model?>(
    T a, {
    B? b,
    int c = 1,
  }) => BoundedProvider<T, B>._(argument: (a, b: b, c: c), from: this);

  @override
  String toString() => r'boundedProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(
    FutureOr<List<T>> Function<T extends num, B extends m.Model?>(
      Ref ref,
      (T, {B? b, int c}) args,
    )
    create,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as BoundedProvider;
      return provider._captureGenerics(<T extends num, B extends m.Model?>() {
        provider as BoundedProvider<T, B>;
        final argument = provider.argument as (T, {B? b, int c});
        return provider
            .$view(create: (ref) => create(ref, argument))
            .$createElement(pointer);
      });
    },
  );
}

@ProviderFor(single)
final singleProvider = SingleFamily._();

final class SingleProvider<T extends Object>
    extends $FunctionalProvider<AsyncValue<T>, T, Stream<T>>
    with $FutureModifier<T>, $StreamProvider<T> {
  SingleProvider._({
    required SingleFamily super.from,
    required T super.argument,
  }) : super(
         retry: null,
         name: r'singleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$singleHash();

  @override
  String toString() {
    return r'singleProvider'
        '<${T}>'
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<T> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<T> create(Ref ref) {
    final argument = this.argument as T;
    return single<T>(ref, argument);
  }

  $R _captureGenerics<$R>($R Function<T extends Object>() cb) {
    return cb<T>();
  }

  @override
  bool operator ==(Object other) {
    return other is SingleProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$singleHash() => r'cd016e02806f17091c8a20212a68b7ff6cfad020';

final class SingleFamily extends $Family {
  SingleFamily._()
    : super(
        retry: null,
        name: r'singleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SingleProvider<T> call<T extends Object>(T a) =>
      SingleProvider<T>._(argument: a, from: this);

  @override
  String toString() => r'singleProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(
    Stream<T> Function<T extends Object>(Ref ref, T args) create,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as SingleProvider;
      return provider._captureGenerics(<T extends Object>() {
        provider as SingleProvider<T>;
        final argument = provider.argument as T;
        return provider
            .$view(create: (ref) => create(ref, argument))
            .$createElement(pointer);
      });
    },
  );
}

@ProviderFor(Generic)
final genericProvider = GenericFamily._();

final class GenericProvider<T> extends $NotifierProvider<Generic<T>, T> {
  GenericProvider._({required GenericFamily super.from})
    : super(
        argument: null,
        retry: null,
        name: r'genericProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$genericHash();

  @override
  String toString() {
    return r'genericProvider'
        '<${T}>'
        '()';
  }

  @$internal
  @override
  Generic<T> create() => Generic<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(T value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<T>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is GenericProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$genericHash() => r'25443ebc92c22a808b17e7247833ca96c6ab7545';

final class GenericFamily extends $Family {
  GenericFamily._()
    : super(
        retry: null,
        name: r'genericProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GenericProvider<T> call<T>() => GenericProvider<T>._(from: this);

  @override
  String toString() => r'genericProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(Generic<T> Function<T>() create) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericProvider;
      return provider._captureGenerics(<T>() {
        provider as GenericProvider<T>;
        return provider.$view(create: create<T>).$createElement(pointer);
      });
    },
  );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(
    T Function<T>(Ref ref, Generic<T> notifier) build,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericProvider;
      return provider._captureGenerics(<T>() {
        provider as GenericProvider<T>;
        return provider
            .$view(runNotifierBuildOverride: build<T>)
            .$createElement(pointer);
      });
    },
  );
}

abstract class _$Generic<T> extends $Notifier<T> {
  T build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<T, T>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<T, T>, T, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GenericNotifier)
final genericProvider = GenericNotifierFamily._();

final class GenericNotifierProvider<T extends num, K>
    extends $AsyncNotifierProvider<GenericNotifier<T, K>, Map<T, K>> {
  GenericNotifierProvider._({
    required GenericNotifierFamily super.from,
    required (T, K?) super.argument,
  }) : super(
         retry: null,
         name: r'genericProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$genericNotifierHash();

  @override
  String toString() {
    return r'genericProvider'
        '<${T}, ${K}>'
        '$argument';
  }

  @$internal
  @override
  GenericNotifier<T, K> create() => GenericNotifier<T, K>();

  $R _captureGenerics<$R>($R Function<T extends num, K>() cb) {
    return cb<T, K>();
  }

  @override
  bool operator ==(Object other) {
    return other is GenericNotifierProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$genericNotifierHash() => r'3acfef340dcf9acf4a10848f0f0236218d6c3002';

final class GenericNotifierFamily extends $Family {
  GenericNotifierFamily._()
    : super(
        retry: null,
        name: r'genericProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  GenericNotifierProvider<T, K> call<T extends num, K>(T first, [K? second]) =>
      GenericNotifierProvider<T, K>._(argument: (first, second), from: this);

  @override
  String toString() => r'genericProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(
    GenericNotifier<T, K> Function<T extends num, K>() create,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericNotifierProvider;
      return provider._captureGenerics(<T extends num, K>() {
        provider as GenericNotifierProvider<T, K>;
        return provider.$view(create: create<T, K>).$createElement(pointer);
      });
    },
  );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(
    FutureOr<Map<T, K>> Function<T extends num, K>(
      Ref ref,
      GenericNotifier<T, K> notifier,
    )
    build,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericNotifierProvider;
      return provider._captureGenerics(<T extends num, K>() {
        provider as GenericNotifierProvider<T, K>;
        return provider
            .$view(runNotifierBuildOverride: build<T, K>)
            .$createElement(pointer);
      });
    },
  );
}

abstract class _$GenericNotifier<T extends num, K>
    extends $AsyncNotifier<Map<T, K>> {
  late final _$args = ref.$arg as (T, K?);
  T get first => _$args.$1;
  K? get second => _$args.$2;

  FutureOr<Map<T, K>> build(T first, [K? second]);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Map<T, K>>, Map<T, K>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Map<T, K>>, Map<T, K>>,
              AsyncValue<Map<T, K>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

@ProviderFor(GenericStream)
final genericStreamProvider = GenericStreamFamily._();

final class GenericStreamProvider<T>
    extends $StreamNotifierProvider<GenericStream<T>, T> {
  GenericStreamProvider._({
    required GenericStreamFamily super.from,
    required List<T> super.argument,
  }) : super(
         retry: null,
         name: r'genericStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$genericStreamHash();

  @override
  String toString() {
    return r'genericStreamProvider'
        '<${T}>'
        '($argument)';
  }

  @$internal
  @override
  GenericStream<T> create() => GenericStream<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  @override
  bool operator ==(Object other) {
    return other is GenericStreamProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$genericStreamHash() => r'583d29be78d32edd0de225b0e977925b84021428';

final class GenericStreamFamily extends $Family {
  GenericStreamFamily._()
    : super(
        retry: null,
        name: r'genericStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GenericStreamProvider<T> call<T>({required List<T> values}) =>
      GenericStreamProvider<T>._(argument: values, from: this);

  @override
  String toString() => r'genericStreamProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(GenericStream<T> Function<T>() create) =>
      $FamilyOverride(
        from: this,
        createElement: (pointer) {
          final provider = pointer.origin as GenericStreamProvider;
          return provider._captureGenerics(<T>() {
            provider as GenericStreamProvider<T>;
            return provider.$view(create: create<T>).$createElement(pointer);
          });
        },
      );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(
    Stream<T> Function<T>(Ref ref, GenericStream<T> notifier) build,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericStreamProvider;
      return provider._captureGenerics(<T>() {
        provider as GenericStreamProvider<T>;
        return provider
            .$view(runNotifierBuildOverride: build<T>)
            .$createElement(pointer);
      });
    },
  );
}

abstract class _$GenericStream<T> extends $StreamNotifier<T> {
  late final _$args = ref.$arg as List<T>;
  List<T> get values => _$args;

  Stream<T> build({required List<T> values});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<T>, T>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<T>, T>,
              AsyncValue<T>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(values: _$args));
  }
}
