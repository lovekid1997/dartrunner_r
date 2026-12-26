// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aliased.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@r.ProviderFor(sync)
final syncProvider = SyncProvider._();

final class SyncProvider extends r.$FunctionalProvider<int, int, int>
    with r.$Provider<int> {
  SyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncHash();

  @r.$internal
  @override
  r.$ProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$ProviderElement(pointer);

  @override
  int create(r.Ref ref) {
    return sync(ref);
  }

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }
}

String _$syncHash() => r'1a8b79d27bfd716e4e51e4e050f0862d05c52692';

@r.ProviderFor(future)
final futureProvider = FutureFamily._();

final class FutureProvider
    extends r.$FunctionalProvider<r.AsyncValue<int>, int, r.FutureOr<int>>
    with r.$FutureModifier<int>, r.$FutureProvider<int> {
  FutureProvider._({
    required FutureFamily super.from,
    required (int, {String? name}) super.argument,
  }) : super(
         retry: null,
         name: r'futureProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$futureHash();

  @override
  String toString() {
    return r'futureProvider'
        ''
        '$argument';
  }

  @r.$internal
  @override
  r.$FutureProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$FutureProviderElement(pointer);

  @override
  r.FutureOr<int> create(r.Ref ref) {
    final argument = this.argument as (int, {String? name});
    return future(ref, argument.$1, name: argument.name);
  }

  @override
  bool operator ==(Object other) {
    return other is FutureProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$futureHash() => r'9ee8b9e5cb90323ee7a2bfbf35c3309cdf61f054';

final class FutureFamily extends r.$Family
    with r.$FunctionalFamilyOverride<r.FutureOr<int>, (int, {String? name})> {
  FutureFamily._()
    : super(
        retry: null,
        name: r'futureProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FutureProvider call(int id, {String? name}) =>
      FutureProvider._(argument: (id, name: name), from: this);

  @override
  String toString() => r'futureProvider';
}

@r.ProviderFor(stream)
final streamProvider = StreamProvider._();

final class StreamProvider
    extends r.$FunctionalProvider<r.AsyncValue<int>, int, Stream<int>>
    with r.$FutureModifier<int>, r.$StreamProvider<int> {
  StreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streamProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streamHash();

  @r.$internal
  @override
  r.$StreamProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$StreamProviderElement(pointer);

  @override
  Stream<int> create(r.Ref ref) {
    return stream(ref);
  }
}

String _$streamHash() => r'7bbd7bad2c2e5cc329731151f78dd92b1b807a57';

@r.ProviderFor(generic)
final genericProvider = GenericFamily._();

final class GenericProvider<T extends num>
    extends r.$FunctionalProvider<int, int, int>
    with r.$Provider<int> {
  GenericProvider._({
    required GenericFamily super.from,
    required T super.argument,
  }) : super(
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
        '($argument)';
  }

  @r.$internal
  @override
  r.$ProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$ProviderElement(pointer);

  @override
  int create(r.Ref ref) {
    final argument = this.argument as T;
    return generic<T>(ref, argument);
  }

  $R _captureGenerics<$R>($R Function<T extends num>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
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

String _$genericHash() => r'19ea8eb684c82ff9109c760601466224868db831';

final class GenericFamily extends r.$Family {
  GenericFamily._()
    : super(
        retry: null,
        name: r'genericProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GenericProvider<T> call<T extends num>(T value) =>
      GenericProvider<T>._(argument: value, from: this);

  @override
  String toString() => r'genericProvider';

  /// {@macro riverpod.override_with}
  r.Override overrideWith(
    int Function<T extends num>(r.Ref ref, T args) create,
  ) => r.$FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericProvider;
      return provider._captureGenerics(<T extends num>() {
        provider as GenericProvider<T>;
        final argument = provider.argument as T;
        return provider
            .$view(create: (ref) => create(ref, argument))
            .$createElement(pointer);
      });
    },
  );
}

@r.ProviderFor(Scoped)
final scopedProvider = ScopedProvider._();

final class ScopedProvider extends r.$NotifierProvider<Scoped, int> {
  ScopedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedProvider',
        isAutoDispose: true,
        dependencies: <r.ProviderOrFamily>[],
        $allTransitiveDependencies: <r.ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$scopedHash();

  @r.$internal
  @override
  Scoped create() => Scoped();

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }
}

String _$scopedHash() => r'4940b1f3ee446bbc9897eb7125f135e60a50e58f';

abstract class _$Scoped extends r.$Notifier<int> {
  int build() => throw r.MissingScopeException(ref);
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<int, int>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              r.AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@r.ProviderFor(Notifier)
final Provider = NotifierFamily._();

final class NotifierProvider extends r.$NotifierProvider<Notifier, int> {
  NotifierProvider._({
    required NotifierFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'Provider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  static final $allTransitiveDependencies0 = scopedProvider;
  static final $allTransitiveDependencies1 = syncProvider;

  @override
  String debugGetCreateSourceHash() => _$notifierHash();

  @override
  String toString() {
    return r'Provider'
        ''
        '$argument';
  }

  @r.$internal
  @override
  Notifier create() => Notifier();

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is NotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$notifierHash() => r'1834d76d375aa51cff6cce3c7d3c82a0cbbf69ce';

final class NotifierFamily extends r.$Family
    with r.$ClassFamilyOverride<Notifier, int, int, int, (int, int)> {
  NotifierFamily._()
    : super(
        retry: null,
        name: r'Provider',
        dependencies: <r.ProviderOrFamily>[scopedProvider, syncProvider],
        $allTransitiveDependencies: <r.ProviderOrFamily>[
          NotifierProvider.$allTransitiveDependencies0,
          NotifierProvider.$allTransitiveDependencies1,
        ],
        isAutoDispose: true,
      );

  NotifierProvider call(int a, int b) =>
      NotifierProvider._(argument: (a, b), from: this);

  @override
  String toString() => r'Provider';
}

abstract class _$Notifier extends r.$Notifier<int> {
  late final _$args = ref.$arg as (int, int);
  int get a => _$args.$1;
  int get b => _$args.$2;

  int build(int a, int b);
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<int, int>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              r.AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

@r.ProviderFor(AsyncOf)
final asyncOfProvider = AsyncOfFamily._();

final class AsyncOfProvider<T>
    extends r.$AsyncNotifierProvider<AsyncOf<T>, T?> {
  AsyncOfProvider._({required AsyncOfFamily super.from})
    : super(
        argument: null,
        retry: null,
        name: r'asyncOfProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncOfHash();

  @override
  String toString() {
    return r'asyncOfProvider'
        '<${T}>'
        '()';
  }

  @r.$internal
  @override
  AsyncOf<T> create() => AsyncOf<T>();

  $R _captureGenerics<$R>($R Function<T>() cb) {
    return cb<T>();
  }

  @override
  bool operator ==(Object other) {
    return other is AsyncOfProvider &&
        other.runtimeType == runtimeType &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, argument);
  }
}

String _$asyncOfHash() => r'c3e50033d29374d30d0a1e59391a1461ae08c306';

final class AsyncOfFamily extends r.$Family {
  AsyncOfFamily._()
    : super(
        retry: null,
        name: r'asyncOfProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AsyncOfProvider<T> call<T>() => AsyncOfProvider<T>._(from: this);

  @override
  String toString() => r'asyncOfProvider';

  /// {@macro riverpod.override_with}
  r.Override overrideWith(AsyncOf<T> Function<T>() create) => r.$FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as AsyncOfProvider;
      return provider._captureGenerics(<T>() {
        provider as AsyncOfProvider<T>;
        return provider.$view(create: create<T>).$createElement(pointer);
      });
    },
  );

  /// {@macro riverpod.override_with_build}
  r.Override overrideWithBuild(
    r.FutureOr<T?> Function<T>(r.Ref ref, AsyncOf<T> notifier) build,
  ) => r.$FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as AsyncOfProvider;
      return provider._captureGenerics(<T>() {
        provider as AsyncOfProvider<T>;
        return provider
            .$view(runNotifierBuildOverride: build<T>)
            .$createElement(pointer);
      });
    },
  );
}

abstract class _$AsyncOf<T> extends r.$AsyncNotifier<T?> {
  r.FutureOr<T?> build();
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<r.AsyncValue<T?>, T?>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              r.AnyNotifier<r.AsyncValue<T?>, T?>,
              r.AsyncValue<T?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@r.ProviderFor(Streamed)
final streamedProvider = StreamedProvider._();

final class StreamedProvider extends r.$StreamNotifierProvider<Streamed, int> {
  StreamedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streamedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streamedHash();

  @r.$internal
  @override
  Streamed create() => Streamed();
}

String _$streamedHash() => r'6ee390a2c235b99bc887a21a9584c65efed4f2c5';

abstract class _$Streamed extends r.$StreamNotifier<int> {
  Stream<int> build();
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<r.AsyncValue<int>, int>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              r.AnyNotifier<r.AsyncValue<int>, int>,
              r.AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@r.ProviderFor(scoped)
final scopedProvider = ScopedProvider._();

final class ScopedProvider extends r.$FunctionalProvider<int, int, int>
    with r.$Provider<int> {
  ScopedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scopedProvider',
        isAutoDispose: true,
        dependencies: <r.ProviderOrFamily>[scopedProvider],
        $allTransitiveDependencies: <r.ProviderOrFamily>[
          ScopedProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = scopedProvider;

  @override
  String debugGetCreateSourceHash() => _$scopedHash();

  @r.$internal
  @override
  r.$ProviderElement<int> $createElement(r.$ProviderPointer pointer) =>
      r.$ProviderElement(pointer);

  @override
  int create(r.Ref ref) {
    return scoped(ref);
  }

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }
}

String _$scopedHash() => r'7e2183963a0c7cd269a74642ca5be3f3ee7268dc';
