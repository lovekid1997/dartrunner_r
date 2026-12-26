// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parameters.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(one)
final oneProvider = OneFamily._();

final class OneProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  OneProvider._({required OneFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'oneProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$oneHash();

  @override
  String toString() {
    return r'oneProvider'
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
    return one(ref, argument);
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
    return other is OneProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$oneHash() => r'e81000e2ba1289a3a91495b1c70ee3f95b7f9f00';

final class OneFamily extends $Family with $FunctionalFamilyOverride<int, int> {
  OneFamily._()
    : super(
        retry: null,
        name: r'oneProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OneProvider call(int a) => OneProvider._(argument: a, from: this);

  @override
  String toString() => r'oneProvider';
}

@ProviderFor(optional)
final optionalProvider = OptionalFamily._();

final class OptionalProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  OptionalProvider._({
    required OptionalFamily super.from,
    required (int, String?, List<int>) super.argument,
  }) : super(
         retry: null,
         name: r'optionalProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$optionalHash();

  @override
  String toString() {
    return r'optionalProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as (int, String?, List<int>);
    return optional(ref, argument.$1, argument.$2, argument.$3);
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
    return other is OptionalProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$optionalHash() => r'fafdb71119995f39351a22388876c0b1765e491a';

final class OptionalFamily extends $Family
    with $FunctionalFamilyOverride<int, (int, String?, List<int>)> {
  OptionalFamily._()
    : super(
        retry: null,
        name: r'optionalProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OptionalProvider call([int a = 1, String? b, List<int> c = const [1, 2]]) =>
      OptionalProvider._(argument: (a, b, c), from: this);

  @override
  String toString() => r'optionalProvider';
}

@ProviderFor(mixed)
final mixedProvider = MixedFamily._();

final class MixedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  MixedProvider._({
    required MixedFamily super.from,
    required (int, String, double) super.argument,
  }) : super(
         retry: null,
         name: r'mixedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mixedHash();

  @override
  String toString() {
    return r'mixedProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as (int, String, double);
    return mixed(ref, argument.$1, argument.$2, argument.$3);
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
    return other is MixedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mixedHash() => r'db5ee36e37a23b935f2ed210ffcd7c6a6f8bb3cf';

final class MixedFamily extends $Family
    with $FunctionalFamilyOverride<int, (int, String, double)> {
  MixedFamily._()
    : super(
        retry: null,
        name: r'mixedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MixedProvider call(int a, String b, [double c = 0.5]) =>
      MixedProvider._(argument: (a, b, c), from: this);

  @override
  String toString() => r'mixedProvider';
}

@ProviderFor(named)
final namedProvider = NamedFamily._();

final class NamedProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  NamedProvider._({
    required NamedFamily super.from,
    required (
      int, {
      String second,
      int third,
      Model fourth,
      Model fifth,
      Kind kind,
      String quote,
      Map<String, List<int>> map,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'namedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$namedHash();

  @override
  String toString() {
    return r'namedProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument =
        this.argument
            as (
              int, {
              String second,
              int third,
              Model fourth,
              Model fifth,
              Kind kind,
              String quote,
              Map<String, List<int>> map,
            });
    return named(
      ref,
      argument.$1,
      second: argument.second,
      third: argument.third,
      fourth: argument.fourth,
      fifth: argument.fifth,
      kind: argument.kind,
      quote: argument.quote,
      map: argument.map,
    );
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
    return other is NamedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$namedHash() => r'f3d797f352f884b59766acbda5c42f1c951fbbfd';

final class NamedFamily extends $Family
    with
        $FunctionalFamilyOverride<
          int,
          (
            int, {
            String second,
            int third,
            Model fourth,
            Model fifth,
            Kind kind,
            String quote,
            Map<String, List<int>> map,
          })
        > {
  NamedFamily._()
    : super(
        retry: null,
        name: r'namedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  NamedProvider call(
    int first, {
    required String second,
    int third = limit,
    Model fourth = const Model(3),
    Model fifth = Model.zero,
    Kind kind = Kind.b,
    String quote = 'it\'s "x"\n',
    Map<String, List<int>> map = const {
      'a': [1],
    },
  }) => NamedProvider._(
    argument: (
      first,
      second: second,
      third: third,
      fourth: fourth,
      fifth: fifth,
      kind: kind,
      quote: quote,
      map: map,
    ),
    from: this,
  );

  @override
  String toString() => r'namedProvider';
}

@ProviderFor(types)
final typesProvider = TypesFamily._();

final class TypesProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  TypesProvider._({
    required TypesFamily super.from,
    required (
      dynamic,
      Object?,
      dynamic,
      void Function(int x, {String? y}),
      Callback,
      Pair<int>,
      (int, {String z}),
      Model,
      Future<int>,
      FutureOr<String?>,
      int Function()?,
      T Function(T),
      Type,
      Never?,
    )
    super.argument,
  }) : super(
         retry: null,
         name: r'typesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$typesHash();

  @override
  String toString() {
    return r'typesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument =
        this.argument
            as (
              dynamic,
              Object?,
              dynamic,
              void Function(int x, {String? y}),
              Callback,
              Pair<int>,
              (int, {String z}),
              Model,
              Future<int>,
              FutureOr<String?>,
              int Function()?,
              T Function(T),
              Type,
              Never?,
            );
    return types(
      ref,
      argument.$1,
      argument.$2,
      argument.$3,
      argument.$4,
      argument.$5,
      argument.$6,
      argument.$7,
      argument.$8,
      argument.$9,
      argument.$10,
      argument.$11,
      argument.$12,
      argument.$13,
      argument.$14,
    );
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
    return other is TypesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$typesHash() => r'd04a1569441ac66f58248a6e3fb4f56614614ad8';

final class TypesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          int,
          (
            dynamic,
            Object?,
            dynamic,
            void Function(int x, {String? y}),
            Callback,
            Pair<int>,
            (int, {String z}),
            Model,
            Future<int>,
            FutureOr<String?>,
            int Function()?,
            T Function(T),
            Type,
            Never?,
          )
        > {
  TypesFamily._()
    : super(
        retry: null,
        name: r'typesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TypesProvider call(
    dynamic a,
    Object? b,
    dynamic c,
    void Function(int x, {String? y}) d,
    Callback e,
    Pair<int> f,
    (int, {String z}) g,
    Model h,
    Future<int> i,
    FutureOr<String?> j,
    int Function()? k,
    T Function(T) l,
    Type m2,
    Never? n,
  ) => TypesProvider._(
    argument: (a, b, c, d, e, f, g, h, i, j, k, l, m2, n),
    from: this,
  );

  @override
  String toString() => r'typesProvider';
}

@ProviderFor(finals)
final finalsProvider = FinalsFamily._();

final class FinalsProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  FinalsProvider._({
    required FinalsFamily super.from,
    required (int, {String? b}) super.argument,
  }) : super(
         retry: null,
         name: r'finalsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$finalsHash();

  @override
  String toString() {
    return r'finalsProvider'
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
    return finals(ref, argument.$1, b: argument.b);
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
    return other is FinalsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$finalsHash() => r'bef4f3c4af101cf7784ddfd3a84d2aae3474675a';

final class FinalsFamily extends $Family
    with $FunctionalFamilyOverride<int, (int, {String? b})> {
  FinalsFamily._()
    : super(
        retry: null,
        name: r'finalsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FinalsProvider call(int a, {String? b}) =>
      FinalsProvider._(argument: (a, b: b), from: this);

  @override
  String toString() => r'finalsProvider';
}

@ProviderFor(kept)
final keptProvider = KeptFamily._();

final class KeptProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  KeptProvider._({required KeptFamily super.from, required int? super.argument})
    : super(
        retry: null,
        name: r'keptProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keptHash();

  @override
  String toString() {
    return r'keptProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as int?;
    return kept(ref, id: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is KeptProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$keptHash() => r'48f76949c1e575a7da92a292829a34e136031ecf';

final class KeptFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, int?> {
  KeptFamily._()
    : super(
        retry: null,
        name: r'keptProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  KeptProvider call({int? id}) => KeptProvider._(argument: id, from: this);

  @override
  String toString() => r'keptProvider';
}

@ProviderFor(streamed)
final streamedProvider = StreamedFamily._();

final class StreamedProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  StreamedProvider._({
    required StreamedFamily super.from,
    required (int, String) super.argument,
  }) : super(
         retry: null,
         name: r'streamedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$streamedHash();

  @override
  String toString() {
    return r'streamedProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as (int, String);
    return streamed(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$streamedHash() => r'8b22830aa165aea4e7dbe217469036356fa3b2d6';

final class StreamedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<int>, (int, String)> {
  StreamedFamily._()
    : super(
        retry: null,
        name: r'streamedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StreamedProvider call(int hash, String provider) =>
      StreamedProvider._(argument: (hash, provider), from: this);

  @override
  String toString() => r'streamedProvider';
}

@ProviderFor(rawFamily)
final rawFamilyProvider = RawFamilyFamily._();

final class RawFamilyProvider
    extends
        $FunctionalProvider<
          Raw<Future<int>>,
          Raw<Future<int>>,
          Raw<Future<int>>
        >
    with $Provider<Raw<Future<int>>> {
  RawFamilyProvider._({
    required RawFamilyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'rawFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rawFamilyHash();

  @override
  String toString() {
    return r'rawFamilyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Raw<Future<int>>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Raw<Future<int>> create(Ref ref) {
    final argument = this.argument as int;
    return rawFamily(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Raw<Future<int>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Raw<Future<int>>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RawFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rawFamilyHash() => r'fa195d5d50fc29c2b6fc96defc45a2980ec74e05';

final class RawFamilyFamily extends $Family
    with $FunctionalFamilyOverride<Raw<Future<int>>, int> {
  RawFamilyFamily._()
    : super(
        retry: null,
        name: r'rawFamilyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RawFamilyProvider call(int a) => RawFamilyProvider._(argument: a, from: this);

  @override
  String toString() => r'rawFamilyProvider';
}

@ProviderFor(Family)
final familyProvider = FamilyFamily._();

final class FamilyProvider extends $NotifierProvider<Family, int> {
  FamilyProvider._({
    required FamilyFamily super.from,
    required (int, {String b, Model c}) super.argument,
  }) : super(
         retry: null,
         name: r'familyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$familyHash();

  @override
  String toString() {
    return r'familyProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  Family create() => Family();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyHash() => r'4f59f4be6f7821b31c5632384202de6bffa6a55b';

final class FamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          Family,
          int,
          int,
          int,
          (int, {String b, Model c})
        > {
  FamilyFamily._()
    : super(
        retry: null,
        name: r'familyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FamilyProvider call(int a, {String b = 'x', required Model c}) =>
      FamilyProvider._(argument: (a, b: b, c: c), from: this);

  @override
  String toString() => r'familyProvider';
}

abstract class _$Family extends $Notifier<int> {
  late final _$args = ref.$arg as (int, {String b, Model c});
  int get a => _$args.$1;
  String get b => _$args.b;
  Model get c => _$args.c;

  int build(int a, {String b = 'x', required Model c});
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
    return element.handleCreate(
      ref,
      () => build(_$args.$1, b: _$args.b, c: _$args.c),
    );
  }
}

@ProviderFor(AsyncFamily)
final asyncFamilyProvider = AsyncFamilyFamily._();

final class AsyncFamilyProvider
    extends $AsyncNotifierProvider<AsyncFamily, Model> {
  AsyncFamilyProvider._({
    required AsyncFamilyFamily super.from,
    required (Model?, int) super.argument,
  }) : super(
         retry: null,
         name: r'asyncFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$asyncFamilyHash();

  @override
  String toString() {
    return r'asyncFamilyProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AsyncFamily create() => AsyncFamily();

  @override
  bool operator ==(Object other) {
    return other is AsyncFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$asyncFamilyHash() => r'1a4b70b66f2634f339a98d2096cbc88e4b8258a6';

final class AsyncFamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          AsyncFamily,
          AsyncValue<Model>,
          Model,
          FutureOr<Model>,
          (Model?, int)
        > {
  AsyncFamilyFamily._()
    : super(
        retry: null,
        name: r'asyncFamilyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AsyncFamilyProvider call(Model? model, [int count = 11]) =>
      AsyncFamilyProvider._(argument: (model, count), from: this);

  @override
  String toString() => r'asyncFamilyProvider';
}

abstract class _$AsyncFamily extends $AsyncNotifier<Model> {
  late final _$args = ref.$arg as (Model?, int);
  Model? get model => _$args.$1;
  int get count => _$args.$2;

  FutureOr<Model> build(Model? model, [int count = 11]);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Model>, Model>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Model>, Model>,
              AsyncValue<Model>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

@ProviderFor(StreamFamily)
final streamFamilyProvider = StreamFamilyFamily._();

final class StreamFamilyProvider
    extends $StreamNotifierProvider<StreamFamily, Kind> {
  StreamFamilyProvider._({
    required StreamFamilyFamily super.from,
    required Set<Kind> super.argument,
  }) : super(
         retry: null,
         name: r'streamFamilyProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$streamFamilyHash();

  @override
  String toString() {
    return r'streamFamilyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StreamFamily create() => StreamFamily();

  @override
  bool operator ==(Object other) {
    return other is StreamFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$streamFamilyHash() => r'695a9184fca67770047007518814a570f60e1981';

final class StreamFamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          StreamFamily,
          AsyncValue<Kind>,
          Kind,
          Stream<Kind>,
          Set<Kind>
        > {
  StreamFamilyFamily._()
    : super(
        retry: null,
        name: r'streamFamilyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  StreamFamilyProvider call(Set<Kind> kinds) =>
      StreamFamilyProvider._(argument: kinds, from: this);

  @override
  String toString() => r'streamFamilyProvider';
}

abstract class _$StreamFamily extends $StreamNotifier<Kind> {
  late final _$args = ref.$arg as Set<Kind>;
  Set<Kind> get kinds => _$args;

  Stream<Kind> build(Set<Kind> kinds);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Kind>, Kind>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Kind>, Kind>,
              AsyncValue<Kind>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(UntypedFamily)
final untypedFamilyProvider = UntypedFamilyFamily._();

final class UntypedFamilyProvider
    extends $NotifierProvider<UntypedFamily, dynamic> {
  UntypedFamilyProvider._({
    required UntypedFamilyFamily super.from,
    required (dynamic, dynamic) super.argument,
  }) : super(
         retry: null,
         name: r'untypedFamilyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$untypedFamilyHash();

  @override
  String toString() {
    return r'untypedFamilyProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  UntypedFamily create() => UntypedFamily();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(dynamic value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<dynamic>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UntypedFamilyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$untypedFamilyHash() => r'12c6a86c5b69b793daa412cf7017a00acbdbc913';

final class UntypedFamilyFamily extends $Family
    with
        $ClassFamilyOverride<
          UntypedFamily,
          dynamic,
          dynamic,
          dynamic,
          (dynamic, dynamic)
        > {
  UntypedFamilyFamily._()
    : super(
        retry: null,
        name: r'untypedFamilyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UntypedFamilyProvider call(dynamic a, [dynamic b]) =>
      UntypedFamilyProvider._(argument: (a, b), from: this);

  @override
  String toString() => r'untypedFamilyProvider';
}

abstract class _$UntypedFamily extends $Notifier<dynamic> {
  late final _$args = ref.$arg as (dynamic, dynamic);
  dynamic get a => _$args.$1;
  dynamic get b => _$args.$2;

  dynamic build(dynamic a, [dynamic b]);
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
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
