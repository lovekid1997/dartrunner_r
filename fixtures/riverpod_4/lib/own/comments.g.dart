// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// First line.
/// Second line.
// A comment after it.

@ProviderFor(first)
final firstProvider = FirstFamily._();

/// First line.
/// Second line.
// A comment after it.

final class FirstProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// First line.
  /// Second line.
  // A comment after it.
  FirstProvider._({
    required FirstFamily super.from,
    required (int, int, {int c, int? d}) super.argument,
  }) : super(
         retry: null,
         name: r'firstProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$firstHash();

  @override
  String toString() {
    return r'firstProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    final argument = this.argument as (int, int, {int c, int? d});
    return first(ref, argument.$1, argument.$2, c: argument.c, d: argument.d);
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
    return other is FirstProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$firstHash() => r'af8ad6de41b0d0593ffca13b51684cb319377a6c';

/// First line.
/// Second line.
// A comment after it.

final class FirstFamily extends $Family
    with $FunctionalFamilyOverride<int, (int, int, {int c, int? d})> {
  FirstFamily._()
    : super(
        retry: null,
        name: r'firstProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// First line.
  /// Second line.
  // A comment after it.

  FirstProvider call(int a, int b, {required int c, @deprecated int? d}) =>
      FirstProvider._(argument: (a, b, c: c, d: d), from: this);

  @override
  String toString() => r'firstProvider';
}

/// After the annotation.

@ProviderFor(Second)
final secondProvider = SecondFamily._();

/// After the annotation.
final class SecondProvider extends $NotifierProvider<Second, int> {
  /// After the annotation.
  SecondProvider._({
    required SecondFamily super.from,
    required (int, int, {int c, int? d}) super.argument,
  }) : super(
         retry: null,
         name: r'secondProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$secondHash();

  @override
  String toString() {
    return r'secondProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  Second create() => Second();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SecondProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$secondHash() => r'901433c1dbfb152e07b2e39fe8ef2d2a5e6d9aaf';

/// After the annotation.

final class SecondFamily extends $Family
    with
        $ClassFamilyOverride<
          Second,
          int,
          int,
          int,
          (int, int, {int c, int? d})
        > {
  SecondFamily._()
    : super(
        retry: null,
        name: r'secondProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// After the annotation.

  SecondProvider call(int a, int b, {required int c, @deprecated int? d}) =>
      SecondProvider._(argument: (a, b, c: c, d: d), from: this);

  @override
  String toString() => r'secondProvider';
}

/// After the annotation.

abstract class _$Second extends $Notifier<int> {
  late final _$args = ref.$arg as (int, int, {int c, int? d});
  int get a => _$args.$1;

  /// About b.
  // More about b.
  int get b => _$args.$2;
  int get c => _$args.c;
  @deprecated
  int? get d => _$args.d;

  int build(int a, int b, {required int c, @deprecated int? d});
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
      () => build(_$args.$1, _$args.$2, c: _$args.c, d: _$args.d),
    );
  }
}

/** Old
 * style. */

@ProviderFor(Third)
final thirdProvider = ThirdFamily._();

/** Old
 * style. */
final class ThirdProvider extends $NotifierProvider<Third, int> {
  /** Old
 * style. */
  ThirdProvider._({
    required ThirdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'thirdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$thirdHash();

  @override
  String toString() {
    return r'thirdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Third create() => Third();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ThirdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$thirdHash() => r'a67eb1637d473b1157041a939170f843a503bcb7';

/** Old
 * style. */

final class ThirdFamily extends $Family
    with $ClassFamilyOverride<Third, int, int, int, int> {
  ThirdFamily._()
    : super(
        retry: null,
        name: r'thirdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /** Old
 * style. */

  ThirdProvider call(@deprecated int a) =>
      ThirdProvider._(argument: a, from: this);

  @override
  String toString() => r'thirdProvider';
}
/** Old
 * style. */

abstract class _$Third extends $Notifier<int> {
  late final _$args = ref.$arg as int;

  /// About a.
  @deprecated
  int get a => _$args;

  int build(@deprecated int a);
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

@ProviderFor(fourth)
final fourthProvider = FourthProvider._();

final class FourthProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  FourthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fourthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fourthHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return fourth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$fourthHash() => r'1375cfe42cc6f33b7d5f9e2eeb35651626b34692';
