// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'names.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$privateHash() => r'a26c8b10b07df1156ec3e03d6687c3b192a2a723';

/// See also [_private].
@ProviderFor(_private)
final _privateProvider = AutoDisposeProvider<int>.internal(
  _private,
  name: r'_privateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$privateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef _PrivateRef = AutoDisposeProviderRef<int>;
String _$privateFamilyHash() => r'ca159414487811220ffe04a8d5ba65bd180d0d38';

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

/// See also [_privateFamily].
@ProviderFor(_privateFamily)
const _privateFamilyProvider = _PrivateFamilyFamily();

/// See also [_privateFamily].
class _PrivateFamilyFamily extends Family<int> {
  /// See also [_privateFamily].
  const _PrivateFamilyFamily();

  /// See also [_privateFamily].
  _PrivateFamilyProvider call(
    int a,
  ) {
    return _PrivateFamilyProvider(
      a,
    );
  }

  @override
  _PrivateFamilyProvider getProviderOverride(
    covariant _PrivateFamilyProvider provider,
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
  String? get name => r'_privateFamilyProvider';
}

/// See also [_privateFamily].
class _PrivateFamilyProvider extends AutoDisposeProvider<int> {
  /// See also [_privateFamily].
  _PrivateFamilyProvider(
    int a,
  ) : this._internal(
          (ref) => _privateFamily(
            ref as _PrivateFamilyRef,
            a,
          ),
          from: _privateFamilyProvider,
          name: r'_privateFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$privateFamilyHash,
          dependencies: _PrivateFamilyFamily._dependencies,
          allTransitiveDependencies:
              _PrivateFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  _PrivateFamilyProvider._internal(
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
    int Function(_PrivateFamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: _PrivateFamilyProvider._internal(
        (ref) => create(ref as _PrivateFamilyRef),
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
    return _PrivateFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is _PrivateFamilyProvider && other.a == a;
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
mixin _PrivateFamilyRef on AutoDisposeProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _PrivateFamilyProviderElement extends AutoDisposeProviderElement<int>
    with _PrivateFamilyRef {
  _PrivateFamilyProviderElement(super.provider);

  @override
  int get a => (origin as _PrivateFamilyProvider).a;
}

String _$upperCaseHash() => r'a1a58fc7902cbacf0e488ec3030b2a5cf12a1e46';

/// See also [UpperCase].
@ProviderFor(UpperCase)
final upperCaseProvider = AutoDisposeProvider<int>.internal(
  UpperCase,
  name: r'upperCaseProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$upperCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UpperCaseRef = AutoDisposeProviderRef<int>;
String _$aHash() => r'c56a7004eafdeb1d39a44acede39f18420571022';

/// See also [a].
@ProviderFor(a)
final aProvider = AutoDisposeProvider<int>.internal(
  a,
  name: r'aProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$aHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ARef = AutoDisposeProviderRef<int>;
String _$with$dollarHash() => r'694efdbb464f1eae479242a5b63c64c2e0b138cb';

/// See also [with$dollar].
@ProviderFor(with$dollar)
final with$dollarProvider = AutoDisposeProvider<int>.internal(
  with$dollar,
  name: r'with$dollarProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$with$dollarHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef With$dollarRef = AutoDisposeProviderRef<int>;
String _$$leadingHash() => r'e61968f3acafd423cbebdba950bb91021b01611e';

/// See also [$leading].
@ProviderFor($leading)
final $leadingProvider = AutoDisposeProvider<int>.internal(
  $leading,
  name: r'$leadingProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$$leadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef $LeadingRef = AutoDisposeProviderRef<int>;
String _$$leadingFamilyHash() => r'191fbde4657dc29bb8073cf2d5fb765ccbfcec2f';

/// See also [$leadingFamily].
@ProviderFor($leadingFamily)
const $leadingFamilyProvider = $LeadingFamilyFamily();

/// See also [$leadingFamily].
class $LeadingFamilyFamily extends Family<int> {
  /// See also [$leadingFamily].
  const $LeadingFamilyFamily();

  /// See also [$leadingFamily].
  $LeadingFamilyProvider call(
    int $a,
    int _b,
  ) {
    return $LeadingFamilyProvider(
      $a,
      _b,
    );
  }

  @override
  $LeadingFamilyProvider getProviderOverride(
    covariant $LeadingFamilyProvider provider,
  ) {
    return call(
      provider.$a,
      provider._b,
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
  String? get name => r'$leadingFamilyProvider';
}

/// See also [$leadingFamily].
class $LeadingFamilyProvider extends AutoDisposeProvider<int> {
  /// See also [$leadingFamily].
  $LeadingFamilyProvider(
    int $a,
    int _b,
  ) : this._internal(
          (ref) => $leadingFamily(
            ref as $LeadingFamilyRef,
            $a,
            _b,
          ),
          from: $leadingFamilyProvider,
          name: r'$leadingFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$$leadingFamilyHash,
          dependencies: $LeadingFamilyFamily._dependencies,
          allTransitiveDependencies:
              $LeadingFamilyFamily._allTransitiveDependencies,
          $a: $a,
          _b: _b,
        );

  $LeadingFamilyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.$a,
    required this._b,
  }) : super.internal();

  final int $a;
  final int _b;

  @override
  Override overrideWith(
    int Function($LeadingFamilyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: $LeadingFamilyProvider._internal(
        (ref) => create(ref as $LeadingFamilyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        $a: $a,
        _b: _b,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _$LeadingFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is $LeadingFamilyProvider && other.$a == $a && other._b == _b;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, $a.hashCode);
    hash = _SystemHash.combine(hash, _b.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin $LeadingFamilyRef on AutoDisposeProviderRef<int> {
  /// The parameter `$a` of this provider.
  int get $a;

  /// The parameter `_b` of this provider.
  int get _b;
}

class _$LeadingFamilyProviderElement extends AutoDisposeProviderElement<int>
    with $LeadingFamilyRef {
  _$LeadingFamilyProviderElement(super.provider);

  @override
  int get $a => (origin as $LeadingFamilyProvider).$a;
  @override
  int get _b => (origin as $LeadingFamilyProvider)._b;
}

String _$1digitHash() => r'16624cf48edf0db9f2159c1290dc436eaf5f5f89';

/// See also [_1digit].
@ProviderFor(_1digit)
final _1digitProvider = AutoDisposeProvider<int>.internal(
  _1digit,
  name: r'_1digitProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$1digitHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef _1DigitRef = AutoDisposeProviderRef<int>;
String _$_twiceHash() => r'e4a67caafa5ccf671b553e8f4abb174718c9fbf2';

/// See also [__twice].
@ProviderFor(__twice)
final __twiceProvider = AutoDisposeProvider<int>.internal(
  __twice,
  name: r'__twiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$_twiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef __TwiceRef = AutoDisposeProviderRef<int>;
String
    _$aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesHash() =>
        r'bbfff9e42b1067cd6710f67ff1aa7e1f1423f63c';

/// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
@ProviderFor(
    aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces)
const aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider =
    AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesFamily();

/// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
class AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesFamily
    extends Family<int> {
  /// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
  const AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesFamily();

  /// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
  AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider
      call(
    int aLongParameterName,
    String anotherLongParameterName,
  ) {
    return AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider(
      aLongParameterName,
      anotherLongParameterName,
    );
  }

  @override
  AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider
      getProviderOverride(
    covariant AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider
        provider,
  ) {
    return call(
      provider.aLongParameterName,
      provider.anotherLongParameterName,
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
  String? get name =>
      r'aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider';
}

/// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
class AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider
    extends AutoDisposeProvider<int> {
  /// See also [aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces].
  AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider(
    int aLongParameterName,
    String anotherLongParameterName,
  ) : this._internal(
          (ref) =>
              aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlaces(
            ref as AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesRef,
            aLongParameterName,
            anotherLongParameterName,
          ),
          from:
              aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider,
          name:
              r'aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider',
          debugGetCreateSourceHash: const bool.fromEnvironment(
                  'dart.vm.product')
              ? null
              : _$aVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesHash,
          dependencies:
              AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesFamily
                  ._dependencies,
          allTransitiveDependencies:
              AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesFamily
                  ._allTransitiveDependencies,
          aLongParameterName: aLongParameterName,
          anotherLongParameterName: anotherLongParameterName,
        );

  AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.aLongParameterName,
    required this.anotherLongParameterName,
  }) : super.internal();

  final int aLongParameterName;
  final String anotherLongParameterName;

  @override
  Override overrideWith(
    int Function(
            AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesRef
                provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override:
          AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider
              ._internal(
        (ref) => create(ref
            as AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        aLongParameterName: aLongParameterName,
        anotherLongParameterName: anotherLongParameterName,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int> createElement() {
    return _AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProviderElement(
        this);
  }

  @override
  bool operator ==(Object other) {
    return other
            is AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider &&
        other.aLongParameterName == aLongParameterName &&
        other.anotherLongParameterName == anotherLongParameterName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, aLongParameterName.hashCode);
    hash = _SystemHash.combine(hash, anotherLongParameterName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesRef
    on AutoDisposeProviderRef<int> {
  /// The parameter `aLongParameterName` of this provider.
  int get aLongParameterName;

  /// The parameter `anotherLongParameterName` of this provider.
  String get anotherLongParameterName;
}

class _AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProviderElement
    extends AutoDisposeProviderElement<int>
    with
        AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesRef {
  _AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProviderElement(
      super.provider);

  @override
  int get aLongParameterName => (origin
          as AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider)
      .aLongParameterName;
  @override
  String get anotherLongParameterName => (origin
          as AVeryLongNameOfAProviderThatMakesTheFormatterBreakLinesInManyPlacesProvider)
      .anotherLongParameterName;
}

String _$anotherVeryLongNameOfAProviderWithAVeryLongTypeHash() =>
    r'1f028babd15be36ba98823dacf10a4686060b526';

/// See also [anotherVeryLongNameOfAProviderWithAVeryLongType].
@ProviderFor(anotherVeryLongNameOfAProviderWithAVeryLongType)
final anotherVeryLongNameOfAProviderWithAVeryLongTypeProvider =
    AutoDisposeFutureProvider<Map<String, List<Set<int>>>>.internal(
  anotherVeryLongNameOfAProviderWithAVeryLongType,
  name: r'anotherVeryLongNameOfAProviderWithAVeryLongTypeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$anotherVeryLongNameOfAProviderWithAVeryLongTypeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AnotherVeryLongNameOfAProviderWithAVeryLongTypeRef
    = AutoDisposeFutureProviderRef<Map<String, List<Set<int>>>>;
String _$privateHash() => r'87fa75b71557141cb19b0d055da3862c451f4b50';

/// See also [_Private].
@ProviderFor(_Private)
final _privateProvider = AutoDisposeNotifierProvider<_Private, int>.internal(
  _Private.new,
  name: r'_privateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$privateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Private = AutoDisposeNotifier<int>;
String _$privateFamilyHash() => r'87f8bb938e9250708132f6a83ff7bdce2154e2a5';

abstract class _$PrivateFamily extends BuildlessAutoDisposeNotifier<int> {
  late final int a;

  int build(
    int a,
  );
}

/// See also [_PrivateFamily].
@ProviderFor(_PrivateFamily)
const _privateFamilyProvider = _PrivateFamilyFamily();

/// See also [_PrivateFamily].
class _PrivateFamilyFamily extends Family<int> {
  /// See also [_PrivateFamily].
  const _PrivateFamilyFamily();

  /// See also [_PrivateFamily].
  _PrivateFamilyProvider call(
    int a,
  ) {
    return _PrivateFamilyProvider(
      a,
    );
  }

  @override
  _PrivateFamilyProvider getProviderOverride(
    covariant _PrivateFamilyProvider provider,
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
  String? get name => r'_privateFamilyProvider';
}

/// See also [_PrivateFamily].
class _PrivateFamilyProvider
    extends AutoDisposeNotifierProviderImpl<_PrivateFamily, int> {
  /// See also [_PrivateFamily].
  _PrivateFamilyProvider(
    int a,
  ) : this._internal(
          () => _PrivateFamily()..a = a,
          from: _privateFamilyProvider,
          name: r'_privateFamilyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$privateFamilyHash,
          dependencies: _PrivateFamilyFamily._dependencies,
          allTransitiveDependencies:
              _PrivateFamilyFamily._allTransitiveDependencies,
          a: a,
        );

  _PrivateFamilyProvider._internal(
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
  int runNotifierBuild(
    covariant _PrivateFamily notifier,
  ) {
    return notifier.build(
      a,
    );
  }

  @override
  Override overrideWith(_PrivateFamily Function() create) {
    return ProviderOverride(
      origin: this,
      override: _PrivateFamilyProvider._internal(
        () => create()..a = a,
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
  AutoDisposeNotifierProviderElement<_PrivateFamily, int> createElement() {
    return _PrivateFamilyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is _PrivateFamilyProvider && other.a == a;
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
mixin _PrivateFamilyRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `a` of this provider.
  int get a;
}

class _PrivateFamilyProviderElement
    extends AutoDisposeNotifierProviderElement<_PrivateFamily, int>
    with _PrivateFamilyRef {
  _PrivateFamilyProviderElement(super.provider);

  @override
  int get a => (origin as _PrivateFamilyProvider).a;
}

String _$lowerHash() => r'02f0ed6a3326350d2a39213a0f979b99265099e0';

/// See also [lower].
@ProviderFor(lower)
final lowerProvider = AutoDisposeNotifierProvider<lower, int>.internal(
  lower.new,
  name: r'lowerProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$lowerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$lower = AutoDisposeNotifier<int>;
String _$aBCHash() => r'54626882b8578fd4d51ad0f5c77ca1c3add75b7e';

abstract class _$ABC extends BuildlessAutoDisposeNotifier<int> {
  late final int x;

  int build(
    int x,
  );
}

/// See also [ABC].
@ProviderFor(ABC)
const aBCProvider = ABCFamily();

/// See also [ABC].
class ABCFamily extends Family<int> {
  /// See also [ABC].
  const ABCFamily();

  /// See also [ABC].
  ABCProvider call(
    int x,
  ) {
    return ABCProvider(
      x,
    );
  }

  @override
  ABCProvider getProviderOverride(
    covariant ABCProvider provider,
  ) {
    return call(
      provider.x,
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
  String? get name => r'aBCProvider';
}

/// See also [ABC].
class ABCProvider extends AutoDisposeNotifierProviderImpl<ABC, int> {
  /// See also [ABC].
  ABCProvider(
    int x,
  ) : this._internal(
          () => ABC()..x = x,
          from: aBCProvider,
          name: r'aBCProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product') ? null : _$aBCHash,
          dependencies: ABCFamily._dependencies,
          allTransitiveDependencies: ABCFamily._allTransitiveDependencies,
          x: x,
        );

  ABCProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.x,
  }) : super.internal();

  final int x;

  @override
  int runNotifierBuild(
    covariant ABC notifier,
  ) {
    return notifier.build(
      x,
    );
  }

  @override
  Override overrideWith(ABC Function() create) {
    return ProviderOverride(
      origin: this,
      override: ABCProvider._internal(
        () => create()..x = x,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        x: x,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ABC, int> createElement() {
    return _ABCProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ABCProvider && other.x == x;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, x.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ABCRef on AutoDisposeNotifierProviderRef<int> {
  /// The parameter `x` of this provider.
  int get x;
}

class _ABCProviderElement extends AutoDisposeNotifierProviderElement<ABC, int>
    with ABCRef {
  _ABCProviderElement(super.provider);

  @override
  int get x => (origin as ABCProvider).x;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
