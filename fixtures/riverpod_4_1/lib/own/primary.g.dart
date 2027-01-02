// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primary.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(value)
final valueProvider = ValueFamily._();

final class ValueProvider extends $FunctionalProvider<Value, Value, Value>
    with $Provider<Value> {
  ValueProvider._({
    required ValueFamily super.from,
    required (Value, {Key key, Kind kind}) super.argument,
  }) : super(
         retry: null,
         name: r'valueProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$valueHash();

  @override
  String toString() {
    return r'valueProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<Value> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Value create(Ref ref) {
    final argument = this.argument as (Value, {Key key, Kind kind});
    return value(ref, argument.$1, key: argument.key, kind: argument.kind);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Value value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Value>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ValueProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$valueHash() => r'9ea35f4c55706464b1c9f0c2d296b60c2bd1579f';

final class ValueFamily extends $Family
    with $FunctionalFamilyOverride<Value, (Value, {Key key, Kind kind})> {
  ValueFamily._()
    : super(
        retry: null,
        name: r'valueProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ValueProvider call(
    Value other, {
    Key key = const Key(1),
    Kind kind = Kind.a,
  }) => ValueProvider._(argument: (other, key: key, kind: kind), from: this);

  @override
  String toString() => r'valueProvider';
}

@ProviderFor(values)
final valuesProvider = ValuesProvider._();

final class ValuesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Value>>,
          List<Value>,
          FutureOr<List<Value>>
        >
    with $FutureModifier<List<Value>>, $FutureProvider<List<Value>> {
  ValuesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'valuesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$valuesHash();

  @$internal
  @override
  $FutureProviderElement<List<Value>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Value>> create(Ref ref) {
    return values(ref);
  }
}

String _$valuesHash() => r'6120c2c477a4088355a55d08c7db947eeee436b7';

/// A doc.

@ProviderFor(Empty)
final emptyProvider = EmptyFamily._();

/// A doc.
final class EmptyProvider extends $NotifierProvider<Empty, int> {
  /// A doc.
  EmptyProvider._({
    required EmptyFamily super.from,
    required (Value, Kind?) super.argument,
  }) : super(
         retry: null,
         name: r'emptyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$emptyHash();

  @override
  String toString() {
    return r'emptyProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  Empty create() => Empty();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EmptyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$emptyHash() => r'499c23ac4e2db6aaac4c01e8cb97636a403448bf';

/// A doc.

final class EmptyFamily extends $Family
    with $ClassFamilyOverride<Empty, int, int, int, (Value, Kind?)> {
  EmptyFamily._()
    : super(
        retry: null,
        name: r'emptyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A doc.

  EmptyProvider call(Value a, [Kind? kind]) =>
      EmptyProvider._(argument: (a, kind), from: this);

  @override
  String toString() => r'emptyProvider';
}

/// A doc.

abstract class _$Empty extends $Notifier<int> {
  late final _$args = ref.$arg as (Value, Kind?);
  Value get a => _$args.$1;
  Kind? get kind => _$args.$2;

  int build(Value a, [Kind? kind]);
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
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

@ProviderFor(WithFields)
final withFieldsProvider = WithFieldsProvider._();

final class WithFieldsProvider extends $NotifierProvider<WithFields, Value> {
  WithFieldsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'withFieldsProvider',
        isAutoDispose: false,
        dependencies: <ProviderOrFamily>[emptyProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          WithFieldsProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = emptyProvider;

  @override
  String debugGetCreateSourceHash() => _$withFieldsHash();

  @$internal
  @override
  WithFields create() => WithFields();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Value value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Value>(value),
    );
  }
}

String _$withFieldsHash() => r'fad440d64edb3ca7ebf1158306a7a1e80dbebfdf';

abstract class _$WithFields extends $Notifier<Value> {
  Value build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Value, Value>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Value, Value>,
              Value,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Generic)
final genericProvider = GenericFamily._();

final class GenericProvider<T extends num>
    extends $NotifierProvider<Generic<T>, List<T>> {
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

  $R _captureGenerics<$R>($R Function<T extends num>() cb) {
    return cb<T>();
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<T> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<T>>(value),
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

String _$genericHash() => r'78cb5956aab970bfc46b9ba3f710faf9875e6b6f';

final class GenericFamily extends $Family {
  GenericFamily._()
    : super(
        retry: null,
        name: r'genericProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GenericProvider<T> call<T extends num>() => GenericProvider<T>._(from: this);

  @override
  String toString() => r'genericProvider';

  /// {@macro riverpod.override_with}
  Override overrideWith(Generic<T> Function<T extends num>() create) =>
      $FamilyOverride(
        from: this,
        createElement: (pointer) {
          final provider = pointer.origin as GenericProvider;
          return provider._captureGenerics(<T extends num>() {
            provider as GenericProvider<T>;
            return provider.$view(create: create<T>).$createElement(pointer);
          });
        },
      );

  /// {@macro riverpod.override_with_build}
  Override overrideWithBuild(
    List<T> Function<T extends num>(Ref ref, Generic<T> notifier) build,
  ) => $FamilyOverride(
    from: this,
    createElement: (pointer) {
      final provider = pointer.origin as GenericProvider;
      return provider._captureGenerics(<T extends num>() {
        provider as GenericProvider<T>;
        return provider
            .$view(runNotifierBuildOverride: build<T>)
            .$createElement(pointer);
      });
    },
  );
}

abstract class _$Generic<T extends num> extends $Notifier<List<T>> {
  List<T> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<T>, List<T>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<T>, List<T>>,
              List<T>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(Named)
final renamed = NamedProvider._();

final class NamedProvider extends $StreamNotifierProvider<Named, Value> {
  NamedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'renamed',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$namedHash();

  @$internal
  @override
  Named create() => Named();
}

String _$namedHash() => r'2ea1ebd7fdb83821a596f56241310b261715e3ee';

abstract class _$Named extends $StreamNotifier<Value> {
  Stream<Value> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Value>, Value>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Value>, Value>,
              AsyncValue<Value>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
