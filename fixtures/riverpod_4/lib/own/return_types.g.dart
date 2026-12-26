// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_types.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noType)
final noTypeProvider = NoTypeProvider._();

final class NoTypeProvider
    extends $FunctionalProvider<dynamic, dynamic, dynamic>
    with $Provider<dynamic> {
  NoTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noTypeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noTypeHash();

  @$internal
  @override
  $ProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  dynamic create(Ref ref) {
    return noType(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(dynamic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<dynamic>(value),
    );
  }
}

String _$noTypeHash() => r'75dfe0ac37b6d4bb592109b7ec199ca56b0c9ada';

@ProviderFor(dynamicType)
final dynamicTypeProvider = DynamicTypeProvider._();

final class DynamicTypeProvider
    extends $FunctionalProvider<dynamic, dynamic, dynamic>
    with $Provider<dynamic> {
  DynamicTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dynamicTypeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dynamicTypeHash();

  @$internal
  @override
  $ProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  dynamic create(Ref ref) {
    return dynamicType(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(dynamic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<dynamic>(value),
    );
  }
}

String _$dynamicTypeHash() => r'05b63be07c81849b2e4f7212f08ca8153c691468';

@ProviderFor(nothing)
final nothingProvider = NothingProvider._();

final class NothingProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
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
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return nothing(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$nothingHash() => r'a92bf9f61c11e58e9edec41cf77457fbaac2e544';

@ProviderFor(nullable)
final nullableProvider = NullableProvider._();

final class NullableProvider extends $FunctionalProvider<int?, int?, int?>
    with $Provider<int?> {
  NullableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nullableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nullableHash();

  @$internal
  @override
  $ProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int? create(Ref ref) {
    return nullable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$nullableHash() => r'c031637ea41fe2f2888166a4b0014e21a5b50540';

@ProviderFor(nullableFuture)
final nullableFutureProvider = NullableFutureProvider._();

final class NullableFutureProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  NullableFutureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nullableFutureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nullableFutureHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return nullableFuture(ref);
  }
}

String _$nullableFutureHash() => r'b6918bb3e03e70e188e7f28c49b6620540bdc301';

@ProviderFor(futureOfNullable)
final futureOfNullableProvider = FutureOfNullableProvider._();

final class FutureOfNullableProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, FutureOr<int?>>
    with $FutureModifier<int?>, $FutureProvider<int?> {
  FutureOfNullableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'futureOfNullableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$futureOfNullableHash();

  @$internal
  @override
  $FutureProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int?> create(Ref ref) {
    return futureOfNullable(ref);
  }
}

String _$futureOfNullableHash() => r'437a0fc97be568e4243df3fe8b7a955d0e4fa3a4';

@ProviderFor(future)
final futureProvider = FutureProvider._();

final class FutureProvider
    extends $FunctionalProvider<AsyncValue<dynamic>, dynamic, FutureOr<dynamic>>
    with $FutureModifier<dynamic>, $FutureProvider<dynamic> {
  FutureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'futureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$futureHash();

  @$internal
  @override
  $FutureProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<dynamic> create(Ref ref) {
    return future(ref);
  }
}

String _$futureHash() => r'd9831e7e06a6e8996a7515eb6ade0a48428d6c7f';

@ProviderFor(futureVoid)
final futureVoidProvider = FutureVoidProvider._();

final class FutureVoidProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  FutureVoidProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'futureVoidProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$futureVoidHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return futureVoid(ref);
  }
}

String _$futureVoidHash() => r'8b7b2721e4161d94197c76dc828b6c544a4c5bce';

@ProviderFor(futureOr)
final futureOrProvider = FutureOrProvider._();

final class FutureOrProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, int>>>,
          List<Map<String, int>>,
          FutureOr<List<Map<String, int>>>
        >
    with
        $FutureModifier<List<Map<String, int>>>,
        $FutureProvider<List<Map<String, int>>> {
  FutureOrProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'futureOrProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$futureOrHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, int>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, int>>> create(Ref ref) {
    return futureOr(ref);
  }
}

String _$futureOrHash() => r'2991d5055ea5ecf99c453b7ff690d44e25a7576c';

@ProviderFor(futureOrRaw)
final futureOrRawProvider = FutureOrRawProvider._();

final class FutureOrRawProvider
    extends $FunctionalProvider<AsyncValue<dynamic>, dynamic, FutureOr<dynamic>>
    with $FutureModifier<dynamic>, $FutureProvider<dynamic> {
  FutureOrRawProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'futureOrRawProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$futureOrRawHash();

  @$internal
  @override
  $FutureProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<dynamic> create(Ref ref) {
    return futureOrRaw(ref);
  }
}

String _$futureOrRawHash() => r'5ab170e9908c7860fbf2f7bd1f23fb9f66f2d3c0';

@ProviderFor(streamOfRecord)
final streamOfRecordProvider = StreamOfRecordProvider._();

final class StreamOfRecordProvider
    extends
        $FunctionalProvider<
          AsyncValue<(int, {String name})>,
          (int, {String name}),
          Stream<(int, {String name})>
        >
    with
        $FutureModifier<(int, {String name})>,
        $StreamProvider<(int, {String name})> {
  StreamOfRecordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streamOfRecordProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streamOfRecordHash();

  @$internal
  @override
  $StreamProviderElement<(int, {String name})> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<(int, {String name})> create(Ref ref) {
    return streamOfRecord(ref);
  }
}

String _$streamOfRecordHash() => r'ed2a4be5900fe3ac1ac11dd414db3813bc09872b';

@ProviderFor(stream)
final streamProvider = StreamProvider._();

final class StreamProvider
    extends $FunctionalProvider<AsyncValue<dynamic>, dynamic, Stream<dynamic>>
    with $FutureModifier<dynamic>, $StreamProvider<dynamic> {
  StreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streamHash();

  @$internal
  @override
  $StreamProviderElement<dynamic> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<dynamic> create(Ref ref) {
    return stream(ref);
  }
}

String _$streamHash() => r'8cd0a53381c0ba0fb45673684e982ca8c71aa2f4';

@ProviderFor(raw)
final rawProvider = RawProvider._();

final class RawProvider
    extends
        $FunctionalProvider<
          Raw<Future<int>>,
          Raw<Future<int>>,
          Raw<Future<int>>
        >
    with $Provider<Raw<Future<int>>> {
  RawProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rawProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rawHash();

  @$internal
  @override
  $ProviderElement<Raw<Future<int>>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Raw<Future<int>> create(Ref ref) {
    return raw(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<Future<int>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<Future<int>>>(value),
    );
  }
}

String _$rawHash() => r'0a5f026d42bd302a7dfd1406a98421ff0957e3bb';

@ProviderFor(rawStream)
final rawStreamProvider = RawStreamProvider._();

final class RawStreamProvider
    extends
        $FunctionalProvider<
          Raw<Stream<int>>,
          Raw<Stream<int>>,
          Raw<Stream<int>>
        >
    with $Provider<Raw<Stream<int>>> {
  RawStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rawStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rawStreamHash();

  @$internal
  @override
  $ProviderElement<Raw<Stream<int>>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Raw<Stream<int>> create(Ref ref) {
    return rawStream(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<Stream<int>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<Stream<int>>>(value),
    );
  }
}

String _$rawStreamHash() => r'adbf5d4ea227302b43f4613db48aab3077d3b51e';

@ProviderFor(rawInt)
final rawIntProvider = RawIntProvider._();

final class RawIntProvider
    extends $FunctionalProvider<Raw<int>, Raw<int>, Raw<int>>
    with $Provider<Raw<int>> {
  RawIntProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rawIntProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rawIntHash();

  @$internal
  @override
  $ProviderElement<Raw<int>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Raw<int> create(Ref ref) {
    return rawInt(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<int>>(value),
    );
  }
}

String _$rawIntHash() => r'09d419eaf47a3499ed7df00c0922ef02dfbe7f90';

@ProviderFor(alias)
final aliasProvider = AliasProvider._();

final class AliasProvider extends $FunctionalProvider<Alias, Alias, Alias>
    with $Provider<Alias> {
  AliasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'aliasProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$aliasHash();

  @$internal
  @override
  $ProviderElement<Alias> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Alias create(Ref ref) {
    return alias(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Alias value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Alias>(value),
    );
  }
}

String _$aliasHash() => r'e1c742b2d20a30fa920fe92bfcc356b7c23576c7';

@ProviderFor(prefixed)
final prefixedProvider = PrefixedProvider._();

final class PrefixedProvider
    extends $FunctionalProvider<m.Model, m.Model, m.Model>
    with $Provider<m.Model> {
  PrefixedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefixedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefixedHash();

  @$internal
  @override
  $ProviderElement<m.Model> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  m.Model create(Ref ref) {
    return prefixed(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(m.Model value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<m.Model>(value),
    );
  }
}

String _$prefixedHash() => r'6500696673a47ef6a8cac2458b2679655d871d4d';

@ProviderFor(prefixedFuture)
final prefixedFutureProvider = PrefixedFutureProvider._();

final class PrefixedFutureProvider
    extends $FunctionalProvider<AsyncValue<m.Model>, m.Model, FutureOr<m.Model>>
    with $FutureModifier<m.Model>, $FutureProvider<m.Model> {
  PrefixedFutureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefixedFutureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefixedFutureHash();

  @$internal
  @override
  $FutureProviderElement<m.Model> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<m.Model> create(Ref ref) {
    return prefixedFuture(ref);
  }
}

String _$prefixedFutureHash() => r'7938ec81414d9bd7dbbbba56f9afbd63e0926be1';

@ProviderFor(function)
final functionProvider = FunctionProvider._();

final class FunctionProvider
    extends
        $FunctionalProvider<
          int Function(String a, {required int b}),
          int Function(String a, {required int b}),
          int Function(String a, {required int b})
        >
    with $Provider<int Function(String a, {required int b})> {
  FunctionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'functionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$functionHash();

  @$internal
  @override
  $ProviderElement<int Function(String a, {required int b})> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  int Function(String a, {required int b}) create(Ref ref) {
    return function(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int Function(String a, {required int b}) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<int Function(String a, {required int b})>(value),
    );
  }
}

String _$functionHash() => r'398a62878b39752adb2bdc061972a74847521db3';

@ProviderFor(record)
final recordProvider = RecordProvider._();

final class RecordProvider
    extends $FunctionalProvider<(int, String), (int, String), (int, String)>
    with $Provider<(int, String)> {
  RecordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordHash();

  @$internal
  @override
  $ProviderElement<(int, String)> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  (int, String) create(Ref ref) {
    return record(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue((int, String) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<(int, String)>(value),
    );
  }
}

String _$recordHash() => r'da37b460a962cdca48228169f946c0a90d7145d0';

@ProviderFor(ClassNoType)
final classNoTypeProvider = ClassNoTypeProvider._();

final class ClassNoTypeProvider
    extends $NotifierProvider<ClassNoType, dynamic> {
  ClassNoTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classNoTypeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classNoTypeHash();

  @$internal
  @override
  ClassNoType create() => ClassNoType();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(dynamic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<dynamic>(value),
    );
  }
}

String _$classNoTypeHash() => r'4f1e6c0871baed8d74e5cbd2903a7a795cc418a1';

abstract class _$ClassNoType extends $Notifier<dynamic> {
  dynamic build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<dynamic, dynamic>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<dynamic, dynamic>,
              dynamic,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ClassFuture)
final classFutureProvider = ClassFutureProvider._();

final class ClassFutureProvider
    extends $AsyncNotifierProvider<ClassFuture, int> {
  ClassFutureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classFutureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classFutureHash();

  @$internal
  @override
  ClassFuture create() => ClassFuture();
}

String _$classFutureHash() => r'561533ebd3c48b382ef3c8815490c07efb05b8f2';

abstract class _$ClassFuture extends $AsyncNotifier<int> {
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

@ProviderFor(ClassFutureOr)
final classFutureOrProvider = ClassFutureOrProvider._();

final class ClassFutureOrProvider
    extends $AsyncNotifierProvider<ClassFutureOr, m.Model?> {
  ClassFutureOrProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classFutureOrProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classFutureOrHash();

  @$internal
  @override
  ClassFutureOr create() => ClassFutureOr();
}

String _$classFutureOrHash() => r'e1c1cf977338add0f857954a5f07c98ff97c0186';

abstract class _$ClassFutureOr extends $AsyncNotifier<m.Model?> {
  FutureOr<m.Model?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<m.Model?>, m.Model?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<m.Model?>, m.Model?>,
              AsyncValue<m.Model?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ClassStream)
final classStreamProvider = ClassStreamProvider._();

final class ClassStreamProvider
    extends $StreamNotifierProvider<ClassStream, List<int>> {
  ClassStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classStreamHash();

  @$internal
  @override
  ClassStream create() => ClassStream();
}

String _$classStreamHash() => r'4bd2835a35163a03ac9841b1dce57e9918da659f';

abstract class _$ClassStream extends $StreamNotifier<List<int>> {
  Stream<List<int>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<int>>, List<int>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<int>>, List<int>>,
              AsyncValue<List<int>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ClassRaw)
final classRawProvider = ClassRawProvider._();

final class ClassRawProvider
    extends $NotifierProvider<ClassRaw, Raw<Future<int>>> {
  ClassRawProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classRawProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classRawHash();

  @$internal
  @override
  ClassRaw create() => ClassRaw();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<Future<int>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<Future<int>>>(value),
    );
  }
}

String _$classRawHash() => r'5c56723bf4a2cb38ec42645523f61d4ce7d1c518';

abstract class _$ClassRaw extends $Notifier<Raw<Future<int>>> {
  Raw<Future<int>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Raw<Future<int>>, Raw<Future<int>>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Raw<Future<int>>, Raw<Future<int>>>,
              Raw<Future<int>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ClassVoid)
final classVoidProvider = ClassVoidProvider._();

final class ClassVoidProvider extends $NotifierProvider<ClassVoid, void> {
  ClassVoidProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'classVoidProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$classVoidHash();

  @$internal
  @override
  ClassVoid create() => ClassVoid();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$classVoidHash() => r'89dc81861ffa8c2f1094fee6f3aecf512b2d14b7';

abstract class _$ClassVoid extends $Notifier<void> {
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
