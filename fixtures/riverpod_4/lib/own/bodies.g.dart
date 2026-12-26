// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bodies.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(strings)
final stringsProvider = StringsProvider._();

final class StringsProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  StringsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stringsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stringsHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return strings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$stringsHash() => r'a1c36c2fd711be87a22c08f6ce5a62e52d1144ef';

@ProviderFor(expressions)
final expressionsProvider = ExpressionsFamily._();

final class ExpressionsProvider
    extends $FunctionalProvider<Object?, Object?, Object?>
    with $Provider<Object?> {
  ExpressionsProvider._({
    required ExpressionsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'expressionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expressionsHash();

  @override
  String toString() {
    return r'expressionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Object?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Object? create(Ref ref) {
    final argument = this.argument as int;
    return expressions(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Object? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Object?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ExpressionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expressionsHash() => r'337bdb29b02498f5905474f648f602df713d9d6e';

final class ExpressionsFamily extends $Family
    with $FunctionalFamilyOverride<Object?, int> {
  ExpressionsFamily._()
    : super(
        retry: null,
        name: r'expressionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExpressionsProvider call(int n) =>
      ExpressionsProvider._(argument: n, from: this);

  @override
  String toString() => r'expressionsProvider';
}

@ProviderFor(bools)
final boolsProvider = BoolsProvider._();

final class BoolsProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  BoolsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'boolsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$boolsHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return bools(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$boolsHash() => r'6523d55aedf05f811e610b9456150557a6d06725';

@ProviderFor(statements)
final statementsProvider = StatementsProvider._();

final class StatementsProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  StatementsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statementsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statementsHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return statements(ref);
  }
}

String _$statementsHash() => r'981299c4fdddc67268a154598fbee8a01ac6d9e5';

@ProviderFor(generator)
final generatorProvider = GeneratorFamily._();

final class GeneratorProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  GeneratorProvider._({
    required GeneratorFamily super.from,
    required Kind super.argument,
  }) : super(
         retry: null,
         name: r'generatorProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$generatorHash();

  @override
  String toString() {
    return r'generatorProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as Kind;
    return generator(ref, kind: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GeneratorProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$generatorHash() => r'd9eb58dad32cdb763e414754d9072254698de48a';

final class GeneratorFamily extends $Family
    with $FunctionalFamilyOverride<Stream<int>, Kind> {
  GeneratorFamily._()
    : super(
        retry: null,
        name: r'generatorProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GeneratorProvider call({required Kind kind}) =>
      GeneratorProvider._(argument: kind, from: this);

  @override
  String toString() => r'generatorProvider';
}

@ProviderFor(syncGenerator)
final syncGeneratorProvider = SyncGeneratorProvider._();

final class SyncGeneratorProvider
    extends $FunctionalProvider<Iterable<int>, Iterable<int>, Iterable<int>>
    with $Provider<Iterable<int>> {
  SyncGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncGeneratorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncGeneratorHash();

  @$internal
  @override
  $ProviderElement<Iterable<int>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Iterable<int> create(Ref ref) {
    return syncGenerator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Iterable<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Iterable<int>>(value),
    );
  }
}

String _$syncGeneratorHash() => r'45ca74fa6f8b49da2f9571a570ff5cb975ae2b5c';

@ProviderFor(Body)
final bodyProvider = BodyProvider._();

final class BodyProvider extends $AsyncNotifierProvider<Body, int> {
  BodyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bodyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bodyHash();

  @$internal
  @override
  Body create() => Body();
}

String _$bodyHash() => r'6e92f0df14547998d0222f8dba08f1a68c14cd41';

abstract class _$Body extends $AsyncNotifier<int> {
  FutureOr<int> build();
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
    return element.handleCreate(ref, build);
  }
}
