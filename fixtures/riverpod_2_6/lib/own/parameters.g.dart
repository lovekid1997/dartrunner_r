// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parameters.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$oneHash() => r'e81000e2ba1289a3a91495b1c70ee3f95b7f9f00';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [one].
@ProviderFor(one)
const oneProvider = OneFamily();

/// See also [one].
class OneFamily extends Family<int> {
  /// See also [one].
  const OneFamily();

  /// See also [one].
  OneProvider call(
    int a,
  ) {
    return OneProvider(
      a,
    );
  }

  @override
  OneProvider getProviderOverride(
    covariant OneProvider provider,
  ) {
    return call(
      provider.a,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'oneProvider';
}

/// See also [one].
class OneProvider extends AutoDisposeProvider<int> {
  /// See also [one].
  OneProvider(
    int a,
  ) : this._internal(
          (ref) => one(
            ref as OneRef,
            a,
          ),
          from: oneProvider,
          name: r'oneProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product') ? null : _$oneHash,
          dependencies: OneFamily._dependencies,
          allTransitiveDependencies: OneFamily._allTransitiveDependencies,
          a: a,
        );

  OneProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
  }) : super.internal();

  final int a;

  @override
  Override overrideWith(
    int Function(OneRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OneProvider._internal(
        (ref) => create(ref as OneRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _OneProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OneProvider && other.a == a;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OneRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _OneProviderElement extends AutoDisposeProviderElement<int> with OneRef {
  _OneProviderElement(super.provider);

  @override
  int get a => (origin as OneProvider).a;
}

String _$optionalHash() => r'fafdb71119995f39351a22388876c0b1765e491a';

/// See also [optional].
@ProviderFor(optional)
const optionalProvider = OptionalFamily();

/// See also [optional].
class OptionalFamily extends Family<int> {
  /// See also [optional].
  const OptionalFamily();

  /// See also [optional].
  OptionalProvider call([
    int a = 1,
    String? b,
    List<int> c = const [1, 2],
  ]) {
    return OptionalProvider(
      a,
      b,
      c,
    );
  }

  @override
  OptionalProvider getProviderOverride(
    covariant OptionalProvider provider,
  ) {
    return call(
      provider.a,
      provider.b,
      provider.c,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'optionalProvider';
}

/// See also [optional].
class OptionalProvider extends AutoDisposeProvider<int> {
  /// See also [optional].
  OptionalProvider([
    int a = 1,
    String? b,
    List<int> c = const [1, 2],
  ]) : this._internal(
          (ref) => optional(
            ref as OptionalRef,
            a,
            b,
            c,
          ),
          from: optionalProvider,
          name: r'optionalProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$optionalHash,
          dependencies: OptionalFamily._dependencies,
          allTransitiveDependencies: OptionalFamily._allTransitiveDependencies,
          a: a,
          b: b,
          c: c,
        );

  OptionalProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
    required this.c,
  }) : super.internal();

  final int a;
  final String? b;
  final List<int> c;

  @override
  Override overrideWith(
    int Function(OptionalRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OptionalProvider._internal(
        (ref) => create(ref as OptionalRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
        c: c,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _OptionalProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OptionalProvider &&
        other.a == a &&
        other.b == b &&
        other.c == c;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);
    hash = _SystemHash.combine(hash, c.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OptionalRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  String? get b;

  /// The parameter `c` of this provider.
  List<int> get c;
}

class _OptionalProviderElement extends AutoDisposeProviderElement<int>
    with OptionalRef {
  _OptionalProviderElement(super.provider);

  @override
  int get a => (origin as OptionalProvider).a;
  @override
  String? get b => (origin as OptionalProvider).b;
  @override
  List<int> get c => (origin as OptionalProvider).c;
}

String _$mixedHash() => r'db5ee36e37a23b935f2ed210ffcd7c6a6f8bb3cf';

/// See also [mixed].
@ProviderFor(mixed)
const mixedProvider = MixedFamily();

/// See also [mixed].
class MixedFamily extends Family<int> {
  /// See also [mixed].
  const MixedFamily();

  /// See also [mixed].
  MixedProvider call(
    int a,
    String b, [
    double c = 0.5,
  ]) {
    return MixedProvider(
      a,
      b,
      c,
    );
  }

  @override
  MixedProvider getProviderOverride(
    covariant MixedProvider provider,
  ) {
    return call(
      provider.a,
      provider.b,
      provider.c,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'mixedProvider';
}

/// See also [mixed].
class MixedProvider extends AutoDisposeProvider<int> {
  /// See also [mixed].
  MixedProvider(
    int a,
    String b, [
    double c = 0.5,
  ]) : this._internal(
          (ref) => mixed(
            ref as MixedRef,
            a,
            b,
            c,
          ),
          from: mixedProvider,
          name: r'mixedProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$mixedHash,
          dependencies: MixedFamily._dependencies,
          allTransitiveDependencies: MixedFamily._allTransitiveDependencies,
          a: a,
          b: b,
          c: c,
        );

  MixedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
    required this.c,
  }) : super.internal();

  final int a;
  final String b;
  final double c;

  @override
  Override overrideWith(
    int Function(MixedRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MixedProvider._internal(
        (ref) => create(ref as MixedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
        c: c,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _MixedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MixedProvider &&
        other.a == a &&
        other.b == b &&
        other.c == c;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);
    hash = _SystemHash.combine(hash, c.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MixedRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  String get b;

  /// The parameter `c` of this provider.
  double get c;
}

class _MixedProviderElement extends AutoDisposeProviderElement<int>
    with MixedRef {
  _MixedProviderElement(super.provider);

  @override
  int get a => (origin as MixedProvider).a;
  @override
  String get b => (origin as MixedProvider).b;
  @override
  double get c => (origin as MixedProvider).c;
}

String _$namedHash() => r'5eef7d8a31cad200aa91230a30444ed03e264aa2';

/// See also [named].
@ProviderFor(named)
const namedProvider = NamedFamily();

/// See also [named].
class NamedFamily extends Family<int> {
  /// See also [named].
  const NamedFamily();

  /// See also [named].
  NamedProvider call(
    int first, {
    required String second,
    int third = limit,
    Model fourth = const Model(3),
    Model fifth = Model.zero,
    Kind kind = m.Kind.b,
    String quote = 'it\'s "x" \$1',
    Map<String, List<int>> map = const <String, List<int>>{
      'a': [1]
    },
  }) {
    return NamedProvider(
      first,
      second: second,
      third: third,
      fourth: fourth,
      fifth: fifth,
      kind: kind,
      quote: quote,
      map: map,
    );
  }

  @override
  NamedProvider getProviderOverride(
    covariant NamedProvider provider,
  ) {
    return call(
      provider.first,
      second: provider.second,
      third: provider.third,
      fourth: provider.fourth,
      fifth: provider.fifth,
      kind: provider.kind,
      quote: provider.quote,
      map: provider.map,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'namedProvider';
}

/// See also [named].
class NamedProvider extends AutoDisposeProvider<int> {
  /// See also [named].
  NamedProvider(
    int first, {
    required String second,
    int third = limit,
    Model fourth = const Model(3),
    Model fifth = Model.zero,
    Kind kind = m.Kind.b,
    String quote = 'it\'s "x" \$1',
    Map<String, List<int>> map = const <String, List<int>>{
      'a': [1]
    },
  }) : this._internal(
          (ref) => named(
            ref as NamedRef,
            first,
            second: second,
            third: third,
            fourth: fourth,
            fifth: fifth,
            kind: kind,
            quote: quote,
            map: map,
          ),
          from: namedProvider,
          name: r'namedProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$namedHash,
          dependencies: NamedFamily._dependencies,
          allTransitiveDependencies: NamedFamily._allTransitiveDependencies,
          first: first,
          second: second,
          third: third,
          fourth: fourth,
          fifth: fifth,
          kind: kind,
          quote: quote,
          map: map,
        );

  NamedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.first,
    required this.second,
    required this.third,
    required this.fourth,
    required this.fifth,
    required this.kind,
    required this.quote,
    required this.map,
  }) : super.internal();

  final int first;
  final String second;
  final int third;
  final Model fourth;
  final Model fifth;
  final Kind kind;
  final String quote;
  final Map<String, List<int>> map;

  @override
  Override overrideWith(
    int Function(NamedRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NamedProvider._internal(
        (ref) => create(ref as NamedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        first: first,
        second: second,
        third: third,
        fourth: fourth,
        fifth: fifth,
        kind: kind,
        quote: quote,
        map: map,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _NamedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NamedProvider &&
        other.first == first &&
        other.second == second &&
        other.third == third &&
        other.fourth == fourth &&
        other.fifth == fifth &&
        other.kind == kind &&
        other.quote == quote &&
        other.map == map;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, first.hashCode);
    hash = _SystemHash.combine(hash, second.hashCode);
    hash = _SystemHash.combine(hash, third.hashCode);
    hash = _SystemHash.combine(hash, fourth.hashCode);
    hash = _SystemHash.combine(hash, fifth.hashCode);
    hash = _SystemHash.combine(hash, kind.hashCode);
    hash = _SystemHash.combine(hash, quote.hashCode);
    hash = _SystemHash.combine(hash, map.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin NamedRef on AutoDisposeProviderRef<int> {
  /// The parameter `first` of this provider.
  int get first;

  /// The parameter `second` of this provider.
  String get second;

  /// The parameter `third` of this provider.
  int get third;

  /// The parameter `fourth` of this provider.
  Model get fourth;

  /// The parameter `fifth` of this provider.
  Model get fifth;

  /// The parameter `kind` of this provider.
  Kind get kind;

  /// The parameter `quote` of this provider.
  String get quote;

  /// The parameter `map` of this provider.
  Map<String, List<int>> get map;
}

class _NamedProviderElement extends AutoDisposeProviderElement<int>
    with NamedRef {
  _NamedProviderElement(super.provider);

  @override
  int get first => (origin as NamedProvider).first;
  @override
  String get second => (origin as NamedProvider).second;
  @override
  int get third => (origin as NamedProvider).third;
  @override
  Model get fourth => (origin as NamedProvider).fourth;
  @override
  Model get fifth => (origin as NamedProvider).fifth;
  @override
  Kind get kind => (origin as NamedProvider).kind;
  @override
  String get quote => (origin as NamedProvider).quote;
  @override
  Map<String, List<int>> get map => (origin as NamedProvider).map;
}

String _$typesHash() => r'd04a1569441ac66f58248a6e3fb4f56614614ad8';

/// See also [types].
@ProviderFor(types)
const typesProvider = TypesFamily();

/// See also [types].
class TypesFamily extends Family<int> {
  /// See also [types].
  const TypesFamily();

  /// See also [types].
  TypesProvider call(
    dynamic a,
    Object? b,
    dynamic c,
    void Function(int, {String? y}) d,
    void Function(int) e,
    (int, int) f,
    (int, {String z}) g,
    Model h,
    Future<int> i,
    FutureOr<String?> j,
    int Function()? k,
    T Function<T extends num>(T) l,
    Type m2,
    Never? n,
  ) {
    return TypesProvider(
      a,
      b,
      c,
      d,
      e,
      f,
      g,
      h,
      i,
      j,
      k,
      l,
      m2,
      n,
    );
  }

  @override
  TypesProvider getProviderOverride(
    covariant TypesProvider provider,
  ) {
    return call(
      provider.a,
      provider.b,
      provider.c,
      provider.d,
      provider.e,
      provider.f,
      provider.g,
      provider.h,
      provider.i,
      provider.j,
      provider.k,
      provider.l,
      provider.m2,
      provider.n,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'typesProvider';
}

/// See also [types].
class TypesProvider extends AutoDisposeProvider<int> {
  /// See also [types].
  TypesProvider(
    dynamic a,
    Object? b,
    dynamic c,
    void Function(int, {String? y}) d,
    void Function(int) e,
    (int, int) f,
    (int, {String z}) g,
    Model h,
    Future<int> i,
    FutureOr<String?> j,
    int Function()? k,
    T Function<T extends num>(T) l,
    Type m2,
    Never? n,
  ) : this._internal(
          (ref) => types(
            ref as TypesRef,
            a,
            b,
            c,
            d,
            e,
            f,
            g,
            h,
            i,
            j,
            k,
            l,
            m2,
            n,
          ),
          from: typesProvider,
          name: r'typesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$typesHash,
          dependencies: TypesFamily._dependencies,
          allTransitiveDependencies: TypesFamily._allTransitiveDependencies,
          a: a,
          b: b,
          c: c,
          d: d,
          e: e,
          f: f,
          g: g,
          h: h,
          i: i,
          j: j,
          k: k,
          l: l,
          m2: m2,
          n: n,
        );

  TypesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
    required this.c,
    required this.d,
    required this.e,
    required this.f,
    required this.g,
    required this.h,
    required this.i,
    required this.j,
    required this.k,
    required this.l,
    required this.m2,
    required this.n,
  }) : super.internal();

  final dynamic a;
  final Object? b;
  final dynamic c;
  final void Function(int, {String? y}) d;
  final void Function(int) e;
  final (int, int) f;
  final (int, {String z}) g;
  final Model h;
  final Future<int> i;
  final FutureOr<String?> j;
  final int Function()? k;
  final T Function<T extends num>(T) l;
  final Type m2;
  final Never? n;

  @override
  Override overrideWith(
    int Function(TypesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: TypesProvider._internal(
        (ref) => create(ref as TypesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
        c: c,
        d: d,
        e: e,
        f: f,
        g: g,
        h: h,
        i: i,
        j: j,
        k: k,
        l: l,
        m2: m2,
        n: n,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _TypesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TypesProvider &&
        other.a == a &&
        other.b == b &&
        other.c == c &&
        other.d == d &&
        other.e == e &&
        other.f == f &&
        other.g == g &&
        other.h == h &&
        other.i == i &&
        other.j == j &&
        other.k == k &&
        other.l == l &&
        other.m2 == m2 &&
        other.n == n;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);
    hash = _SystemHash.combine(hash, c.hashCode);
    hash = _SystemHash.combine(hash, d.hashCode);
    hash = _SystemHash.combine(hash, e.hashCode);
    hash = _SystemHash.combine(hash, f.hashCode);
    hash = _SystemHash.combine(hash, g.hashCode);
    hash = _SystemHash.combine(hash, h.hashCode);
    hash = _SystemHash.combine(hash, i.hashCode);
    hash = _SystemHash.combine(hash, j.hashCode);
    hash = _SystemHash.combine(hash, k.hashCode);
    hash = _SystemHash.combine(hash, l.hashCode);
    hash = _SystemHash.combine(hash, m2.hashCode);
    hash = _SystemHash.combine(hash, n.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin TypesRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  dynamic get a;

  /// The parameter `b` of this provider.
  Object? get b;

  /// The parameter `c` of this provider.
  dynamic get c;

  /// The parameter `d` of this provider.
  void Function(int, {String? y}) get d;

  /// The parameter `e` of this provider.
  void Function(int) get e;

  /// The parameter `f` of this provider.
  (int, int) get f;

  /// The parameter `g` of this provider.
  (int, {String z}) get g;

  /// The parameter `h` of this provider.
  Model get h;

  /// The parameter `i` of this provider.
  Future<int> get i;

  /// The parameter `j` of this provider.
  FutureOr<String?> get j;

  /// The parameter `k` of this provider.
  int Function()? get k;

  /// The parameter `l` of this provider.
  T Function<T extends num>(T) get l;

  /// The parameter `m2` of this provider.
  Type get m2;

  /// The parameter `n` of this provider.
  Never? get n;
}

class _TypesProviderElement extends AutoDisposeProviderElement<int>
    with TypesRef {
  _TypesProviderElement(super.provider);

  @override
  dynamic get a => (origin as TypesProvider).a;
  @override
  Object? get b => (origin as TypesProvider).b;
  @override
  dynamic get c => (origin as TypesProvider).c;
  @override
  void Function(int, {String? y}) get d => (origin as TypesProvider).d;
  @override
  void Function(int) get e => (origin as TypesProvider).e;
  @override
  (int, int) get f => (origin as TypesProvider).f;
  @override
  (int, {String z}) get g => (origin as TypesProvider).g;
  @override
  Model get h => (origin as TypesProvider).h;
  @override
  Future<int> get i => (origin as TypesProvider).i;
  @override
  FutureOr<String?> get j => (origin as TypesProvider).j;
  @override
  int Function()? get k => (origin as TypesProvider).k;
  @override
  T Function<T extends num>(T) get l => (origin as TypesProvider).l;
  @override
  Type get m2 => (origin as TypesProvider).m2;
  @override
  Never? get n => (origin as TypesProvider).n;
}

String _$oldStyleHash() => r'722eaa40c66738ec8bc1edfec8d56dbf6d51ce99';

/// See also [oldStyle].
@ProviderFor(oldStyle)
const oldStyleProvider = OldStyleFamily();

/// See also [oldStyle].
class OldStyleFamily extends Family<int> {
  /// See also [oldStyle].
  const OldStyleFamily();

  /// See also [oldStyle].
  OldStyleProvider call(
    int Function(String) callback, {
    void Function()? other,
  }) {
    return OldStyleProvider(
      callback,
      other: other,
    );
  }

  @override
  OldStyleProvider getProviderOverride(
    covariant OldStyleProvider provider,
  ) {
    return call(
      provider.callback,
      other: provider.other,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'oldStyleProvider';
}

/// See also [oldStyle].
class OldStyleProvider extends AutoDisposeProvider<int> {
  /// See also [oldStyle].
  OldStyleProvider(
    int Function(String) callback, {
    void Function()? other,
  }) : this._internal(
          (ref) => oldStyle(
            ref as OldStyleRef,
            callback,
            other: other,
          ),
          from: oldStyleProvider,
          name: r'oldStyleProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$oldStyleHash,
          dependencies: OldStyleFamily._dependencies,
          allTransitiveDependencies: OldStyleFamily._allTransitiveDependencies,
          callback: callback,
          other: other,
        );

  OldStyleProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.callback,
    required this.other,
  }) : super.internal();

  final int Function(String) callback;
  final void Function()? other;

  @override
  Override overrideWith(
    int Function(OldStyleRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OldStyleProvider._internal(
        (ref) => create(ref as OldStyleRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        callback: callback,
        other: other,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _OldStyleProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OldStyleProvider &&
        other.callback == callback &&
        other.other == other;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, callback.hashCode);
    hash = _SystemHash.combine(hash, other.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OldStyleRef on AutoDisposeProviderRef<int> {
  /// The parameter `callback` of this provider.
  int Function(String) get callback;

  /// The parameter `other` of this provider.
  void Function()? get other;
}

class _OldStyleProviderElement extends AutoDisposeProviderElement<int>
    with OldStyleRef {
  _OldStyleProviderElement(super.provider);

  @override
  int Function(String) get callback => (origin as OldStyleProvider).callback;
  @override
  void Function()? get other => (origin as OldStyleProvider).other;
}

String _$finalsHash() => r'bef4f3c4af101cf7784ddfd3a84d2aae3474675a';

/// See also [finals].
@ProviderFor(finals)
const finalsProvider = FinalsFamily();

/// See also [finals].
class FinalsFamily extends Family<int> {
  /// See also [finals].
  const FinalsFamily();

  /// See also [finals].
  FinalsProvider call(
    int a, {
    String? b,
  }) {
    return FinalsProvider(
      a,
      b: b,
    );
  }

  @override
  FinalsProvider getProviderOverride(
    covariant FinalsProvider provider,
  ) {
    return call(
      provider.a,
      b: provider.b,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'finalsProvider';
}

/// See also [finals].
class FinalsProvider extends AutoDisposeProvider<int> {
  /// See also [finals].
  FinalsProvider(
    int a, {
    String? b,
  }) : this._internal(
          (ref) => finals(
            ref as FinalsRef,
            a,
            b: b,
          ),
          from: finalsProvider,
          name: r'finalsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$finalsHash,
          dependencies: FinalsFamily._dependencies,
          allTransitiveDependencies: FinalsFamily._allTransitiveDependencies,
          a: a,
          b: b,
        );

  FinalsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
  }) : super.internal();

  final int a;
  final String? b;

  @override
  Override overrideWith(
    int Function(FinalsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FinalsProvider._internal(
        (ref) => create(ref as FinalsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _FinalsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FinalsProvider && other.a == a && other.b == b;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FinalsRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  String? get b;
}

class _FinalsProviderElement extends AutoDisposeProviderElement<int>
    with FinalsRef {
  _FinalsProviderElement(super.provider);

  @override
  int get a => (origin as FinalsProvider).a;
  @override
  String? get b => (origin as FinalsProvider).b;
}

String _$keptHash() => r'48f76949c1e575a7da92a292829a34e136031ecf';

/// See also [kept].
@ProviderFor(kept)
const keptProvider = KeptFamily();

/// See also [kept].
class KeptFamily extends Family<AsyncValue<String>> {
  /// See also [kept].
  const KeptFamily();

  /// See also [kept].
  KeptProvider call({
    int? id,
  }) {
    return KeptProvider(
      id: id,
    );
  }

  @override
  KeptProvider getProviderOverride(
    covariant KeptProvider provider,
  ) {
    return call(
      id: provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'keptProvider';
}

/// See also [kept].
class KeptProvider extends FutureProvider<String> {
  /// See also [kept].
  KeptProvider({
    int? id,
  }) : this._internal(
          (ref) => kept(
            ref as KeptRef,
            id: id,
          ),
          from: keptProvider,
          name: r'keptProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product') ? null : _$keptHash,
          dependencies: KeptFamily._dependencies,
          allTransitiveDependencies: KeptFamily._allTransitiveDependencies,
          id: id,
        );

  KeptProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int? id;

  @override
  Override overrideWith(
    FutureOr<String> Function(KeptRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: KeptProvider._internal(
        (ref) => create(ref as KeptRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  FutureProviderElement<String> createElement() {
    return _KeptProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is KeptProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin KeptRef on FutureProviderRef<String> {
  /// The parameter `id` of this provider.
  int? get id;
}

class _KeptProviderElement extends FutureProviderElement<String> with KeptRef {
  _KeptProviderElement(super.provider);

  @override
  int? get id => (origin as KeptProvider).id;
}

String _$streamedHash() => r'8b22830aa165aea4e7dbe217469036356fa3b2d6';

/// See also [streamed].
@ProviderFor(streamed)
const streamedProvider = StreamedFamily();

/// See also [streamed].
class StreamedFamily extends Family<AsyncValue<int>> {
  /// See also [streamed].
  const StreamedFamily();

  /// See also [streamed].
  StreamedProvider call(
    int hash,
    String provider,
  ) {
    return StreamedProvider(
      hash,
      provider,
    );
  }

  @override
  StreamedProvider getProviderOverride(
    covariant StreamedProvider provider,
  ) {
    return call(
      provider.hash,
      provider.provider,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'streamedProvider';
}

/// See also [streamed].
class StreamedProvider extends AutoDisposeStreamProvider<int> {
  /// See also [streamed].
  StreamedProvider(
    int hash,
    String provider,
  ) : this._internal(
          (ref) => streamed(
            ref as StreamedRef,
            hash,
            provider,
          ),
          from: streamedProvider,
          name: r'streamedProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamedHash,
          dependencies: StreamedFamily._dependencies,
          allTransitiveDependencies: StreamedFamily._allTransitiveDependencies,
          hash: hash,
          provider: provider,
        );

  StreamedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.hash,
    required this.provider,
  }) : super.internal();

  final int hash;
  final String provider;

  @override
  Override overrideWith(
    Stream<int> Function(StreamedRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamedProvider._internal(
        (ref) => create(ref as StreamedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        hash: hash,
        provider: provider,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<int> createElement() {
    return _StreamedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamedProvider &&
        other.hash == hash &&
        other.provider == provider;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, hash.hashCode);
    hash = _SystemHash.combine(hash, provider.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StreamedRef on AutoDisposeStreamProviderRef<int> {
  /// The parameter `hash` of this provider.
  int get hash;

  /// The parameter `provider` of this provider.
  String get provider;
}

class _StreamedProviderElement extends AutoDisposeStreamProviderElement<int>
    with StreamedRef {
  _StreamedProviderElement(super.provider);

  @override
  int get hash => (origin as StreamedProvider).hash;
  @override
  String get provider => (origin as StreamedProvider).provider;
}

String _$rawFamilyHash() => r'fa195d5d50fc29c2b6fc96defc45a2980ec74e05';

/// See also [rawFamily].
@ProviderFor(rawFamily)
const rawFamilyProvider = RawFamilyFamily();

/// See also [rawFamily].
class RawFamilyFamily extends Family<Raw<Future<int>>> {
  /// See also [rawFamily].
  const RawFamilyFamily();

  /// See also [rawFamily].
  RawFamilyProvider call(
    int a,
  ) {
    return RawFamilyProvider(
      a,
    );
  }

  @override
  RawFamilyProvider getProviderOverride(
    covariant RawFamilyProvider provider,
  ) {
    return call(
      provider.a,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'rawFamilyProvider';
}

/// See also [rawFamily].
class RawFamilyProvider extends AutoDisposeProvider<Raw<Future<int>>> {
  /// See also [rawFamily].
  RawFamilyProvider(
    int a,
  ) : this._internal(
          (ref) => rawFamily(
            ref as RawFamilyRef,
            a,
          ),
          from: rawFamilyProvider,
          name: r'rawFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$rawFamilyHash,
          dependencies: RawFamilyFamily._dependencies,
          allTransitiveDependencies: RawFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  RawFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
  }) : super.internal();

  final int a;

  @override
  Override overrideWith(
    Raw<Future<int>> Function(RawFamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RawFamilyProvider._internal(
        (ref) => create(ref as RawFamilyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<Raw<Future<int>>> createElement() {
    return _RawFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RawFamilyProvider && other.a == a;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RawFamilyRef on AutoDisposeProviderRef<Raw<Future<int>>> {
  /// The parameter `a` of this provider.
  int get a;
}

class _RawFamilyProviderElement
    extends AutoDisposeProviderElement<Raw<Future<int>>> with RawFamilyRef {
  _RawFamilyProviderElement(super.provider);

  @override
  int get a => (origin as RawFamilyProvider).a;
}

String _$familyHash() => r'4f59f4be6f7821b31c5632384202de6bffa6a55b';

abstract class _$Family extends BuildlessAutoDisposeNotifier<int> {
  late final int a;
  late final String b;
  late final Model c;

  int build(
    int a, {
    String b = 'x',
    required Model c,
  });
}

/// See also [Family].
@ProviderFor(Family)
const familyProvider = FamilyFamily();

/// See also [Family].
class FamilyFamily extends Family<int> {
  /// See also [Family].
  const FamilyFamily();

  /// See also [Family].
  FamilyProvider call(
    int a, {
    String b = 'x',
    required Model c,
  }) {
    return FamilyProvider(
      a,
      b: b,
      c: c,
    );
  }

  @override
  FamilyProvider getProviderOverride(
    covariant FamilyProvider provider,
  ) {
    return call(
      provider.a,
      b: provider.b,
      c: provider.c,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'familyProvider';
}

/// See also [Family].
class FamilyProvider extends AutoDisposeNotifierProviderImpl<Family, int> {
  /// See also [Family].
  FamilyProvider(
    int a, {
    String b = 'x',
    required Model c,
  }) : this._internal(
          () => Family()
            ..a = a
            ..b = b
            ..c = c,
          from: familyProvider,
          name: r'familyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$familyHash,
          dependencies: FamilyFamily._dependencies,
          allTransitiveDependencies: FamilyFamily._allTransitiveDependencies,
          a: a,
          b: b,
          c: c,
        );

  FamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
    required this.c,
  }) : super.internal();

  final int a;
  final String b;
  final Model c;

  @override
  int runNotifierBuild(
    covariant Family notifier,
  ) {
    return notifier.build(
      a,
      b: b,
      c: c,
    );
  }

  @override
  Override overrideWith(Family Function() create) {
    return ProviderOverride(
      origin: this,
      override: FamilyProvider._internal(
        () => create()
          ..a = a
          ..b = b
          ..c = c,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
        c: c,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<Family, int> createElement() {
    return _FamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyProvider &&
        other.a == a &&
        other.b == b &&
        other.c == c;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);
    hash = _SystemHash.combine(hash, c.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FamilyRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;

  /// The parameter `b` of this provider.
  String get b;

  /// The parameter `c` of this provider.
  Model get c;
}

class _FamilyProviderElement
    extends AutoDisposeNotifierProviderElement<Family, int> with FamilyRef {
  _FamilyProviderElement(super.provider);

  @override
  int get a => (origin as FamilyProvider).a;
  @override
  String get b => (origin as FamilyProvider).b;
  @override
  Model get c => (origin as FamilyProvider).c;
}

String _$asyncFamilyHash() => r'1a4b70b66f2634f339a98d2096cbc88e4b8258a6';

abstract class _$AsyncFamily extends BuildlessAutoDisposeAsyncNotifier<Model> {
  late final Model? model;
  late final int count;

  FutureOr<Model> build(
    Model? model, [
    int count = limit + 1,
  ]);
}

/// See also [AsyncFamily].
@ProviderFor(AsyncFamily)
const asyncFamilyProvider = AsyncFamilyFamily();

/// See also [AsyncFamily].
class AsyncFamilyFamily extends Family<AsyncValue<Model>> {
  /// See also [AsyncFamily].
  const AsyncFamilyFamily();

  /// See also [AsyncFamily].
  AsyncFamilyProvider call(
    Model? model, [
    int count = limit + 1,
  ]) {
    return AsyncFamilyProvider(
      model,
      count,
    );
  }

  @override
  AsyncFamilyProvider getProviderOverride(
    covariant AsyncFamilyProvider provider,
  ) {
    return call(
      provider.model,
      provider.count,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'asyncFamilyProvider';
}

/// See also [AsyncFamily].
class AsyncFamilyProvider
    extends AutoDisposeAsyncNotifierProviderImpl<AsyncFamily, Model> {
  /// See also [AsyncFamily].
  AsyncFamilyProvider(
    Model? model, [
    int count = limit + 1,
  ]) : this._internal(
          () => AsyncFamily()
            ..model = model
            ..count = count,
          from: asyncFamilyProvider,
          name: r'asyncFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$asyncFamilyHash,
          dependencies: AsyncFamilyFamily._dependencies,
          allTransitiveDependencies:
              AsyncFamilyFamily._allTransitiveDependencies,
          model: model,
          count: count,
        );

  AsyncFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.model,
    required this.count,
  }) : super.internal();

  final Model? model;
  final int count;

  @override
  FutureOr<Model> runNotifierBuild(
    covariant AsyncFamily notifier,
  ) {
    return notifier.build(
      model,
      count,
    );
  }

  @override
  Override overrideWith(AsyncFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: AsyncFamilyProvider._internal(
        () => create()
          ..model = model
          ..count = count,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        model: model,
        count: count,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<AsyncFamily, Model> createElement() {
    return _AsyncFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AsyncFamilyProvider &&
        other.model == model &&
        other.count == count;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, model.hashCode);
    hash = _SystemHash.combine(hash, count.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AsyncFamilyRef on AutoDisposeAsyncNotifierProviderRef<Model> {
  /// The parameter `model` of this provider.
  Model? get model;

  /// The parameter `count` of this provider.
  int get count;
}

class _AsyncFamilyProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<AsyncFamily, Model>
    with AsyncFamilyRef {
  _AsyncFamilyProviderElement(super.provider);

  @override
  Model? get model => (origin as AsyncFamilyProvider).model;
  @override
  int get count => (origin as AsyncFamilyProvider).count;
}

String _$streamFamilyHash() => r'695a9184fca67770047007518814a570f60e1981';

abstract class _$StreamFamily extends BuildlessStreamNotifier<Kind> {
  late final Set<Kind> kinds;

  Stream<Kind> build(
    Set<Kind> kinds,
  );
}

/// See also [StreamFamily].
@ProviderFor(StreamFamily)
const streamFamilyProvider = StreamFamilyFamily();

/// See also [StreamFamily].
class StreamFamilyFamily extends Family<AsyncValue<Kind>> {
  /// See also [StreamFamily].
  const StreamFamilyFamily();

  /// See also [StreamFamily].
  StreamFamilyProvider call(
    Set<Kind> kinds,
  ) {
    return StreamFamilyProvider(
      kinds,
    );
  }

  @override
  StreamFamilyProvider getProviderOverride(
    covariant StreamFamilyProvider provider,
  ) {
    return call(
      provider.kinds,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'streamFamilyProvider';
}

/// See also [StreamFamily].
class StreamFamilyProvider
    extends StreamNotifierProviderImpl<StreamFamily, Kind> {
  /// See also [StreamFamily].
  StreamFamilyProvider(
    Set<Kind> kinds,
  ) : this._internal(
          () => StreamFamily()..kinds = kinds,
          from: streamFamilyProvider,
          name: r'streamFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamFamilyHash,
          dependencies: StreamFamilyFamily._dependencies,
          allTransitiveDependencies:
              StreamFamilyFamily._allTransitiveDependencies,
          kinds: kinds,
        );

  StreamFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.kinds,
  }) : super.internal();

  final Set<Kind> kinds;

  @override
  Stream<Kind> runNotifierBuild(
    covariant StreamFamily notifier,
  ) {
    return notifier.build(
      kinds,
    );
  }

  @override
  Override overrideWith(StreamFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: StreamFamilyProvider._internal(
        () => create()..kinds = kinds,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        kinds: kinds,
      ),
    );
  }

  @override
  StreamNotifierProviderElement<StreamFamily, Kind> createElement() {
    return _StreamFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamFamilyProvider && other.kinds == kinds;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, kinds.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StreamFamilyRef on StreamNotifierProviderRef<Kind> {
  /// The parameter `kinds` of this provider.
  Set<Kind> get kinds;
}

class _StreamFamilyProviderElement
    extends StreamNotifierProviderElement<StreamFamily, Kind>
    with StreamFamilyRef {
  _StreamFamilyProviderElement(super.provider);

  @override
  Set<Kind> get kinds => (origin as StreamFamilyProvider).kinds;
}

String _$untypedFamilyHash() => r'12c6a86c5b69b793daa412cf7017a00acbdbc913';

abstract class _$UntypedFamily extends BuildlessAutoDisposeNotifier<Object?> {
  late final dynamic a;
  late final dynamic b;

  Object? build(
    dynamic a, [
    dynamic b,
  ]);
}

/// See also [UntypedFamily].
@ProviderFor(UntypedFamily)
const untypedFamilyProvider = UntypedFamilyFamily();

/// See also [UntypedFamily].
class UntypedFamilyFamily extends Family<Object?> {
  /// See also [UntypedFamily].
  const UntypedFamilyFamily();

  /// See also [UntypedFamily].
  UntypedFamilyProvider call(
    dynamic a, [
    dynamic b,
  ]) {
    return UntypedFamilyProvider(
      a,
      b,
    );
  }

  @override
  UntypedFamilyProvider getProviderOverride(
    covariant UntypedFamilyProvider provider,
  ) {
    return call(
      provider.a,
      provider.b,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'untypedFamilyProvider';
}

/// See also [UntypedFamily].
class UntypedFamilyProvider
    extends AutoDisposeNotifierProviderImpl<UntypedFamily, Object?> {
  /// See also [UntypedFamily].
  UntypedFamilyProvider(
    dynamic a, [
    dynamic b,
  ]) : this._internal(
          () => UntypedFamily()
            ..a = a
            ..b = b,
          from: untypedFamilyProvider,
          name: r'untypedFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$untypedFamilyHash,
          dependencies: UntypedFamilyFamily._dependencies,
          allTransitiveDependencies:
              UntypedFamilyFamily._allTransitiveDependencies,
          a: a,
          b: b,
        );

  UntypedFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.a,
    required this.b,
  }) : super.internal();

  final dynamic a;
  final dynamic b;

  @override
  Object? runNotifierBuild(
    covariant UntypedFamily notifier,
  ) {
    return notifier.build(
      a,
      b,
    );
  }

  @override
  Override overrideWith(UntypedFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: UntypedFamilyProvider._internal(
        () => create()
          ..a = a
          ..b = b,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        a: a,
        b: b,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<UntypedFamily, Object?> createElement() {
    return _UntypedFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UntypedFamilyProvider && other.a == a && other.b == b;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, a.hashCode);
    hash = _SystemHash.combine(hash, b.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UntypedFamilyRef on AutoDisposeNotifierProviderRef<Object?> {
  /// The parameter `a` of this provider.
  dynamic get a;

  /// The parameter `b` of this provider.
  dynamic get b;
}

class _UntypedFamilyProviderElement
    extends AutoDisposeNotifierProviderElement<UntypedFamily, Object?>
    with UntypedFamilyRef {
  _UntypedFamilyProviderElement(super.provider);

  @override
  dynamic get a => (origin as UntypedFamilyProvider).a;
  @override
  dynamic get b => (origin as UntypedFamilyProvider).b;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
