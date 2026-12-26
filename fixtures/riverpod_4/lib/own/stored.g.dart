// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Items)
@JsonPersist()
final itemsProvider = ItemsProvider._();

@JsonPersist()
final class ItemsProvider
    extends $AsyncNotifierProvider<Items, Map<String, List<Item?>>> {
  ItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'itemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemsHash();

  @$internal
  @override
  Items create() => Items();
}

String _$itemsHash() => r'38c2049a83481f2404efcc1f13744b3cd518eda7';

@JsonPersist()
abstract class _$ItemsBase extends $AsyncNotifier<Map<String, List<Item?>>> {
  FutureOr<Map<String, List<Item?>>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Map<String, List<Item?>>>,
              Map<String, List<Item?>>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Map<String, List<Item?>>>,
                Map<String, List<Item?>>
              >,
              AsyncValue<Map<String, List<Item?>>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ItemOf)
@JsonPersist()
final itemOfProvider = ItemOfFamily._();

@JsonPersist()
final class ItemOfProvider extends $AsyncNotifierProvider<ItemOf, Item> {
  ItemOfProvider._({
    required ItemOfFamily super.from,
    required (int, {String name}) super.argument,
  }) : super(
         retry: null,
         name: r'itemOfProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemOfHash();

  @override
  String toString() {
    return r'itemOfProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ItemOf create() => ItemOf();

  @override
  bool operator ==(Object other) {
    return other is ItemOfProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemOfHash() => r'12babf9028e5c6892c40ef01a6927b10bf03a5d1';

@JsonPersist()
final class ItemOfFamily extends $Family
    with
        $ClassFamilyOverride<
          ItemOf,
          AsyncValue<Item>,
          Item,
          FutureOr<Item>,
          (int, {String name})
        > {
  ItemOfFamily._()
    : super(
        retry: null,
        name: r'itemOfProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  @JsonPersist()
  ItemOfProvider call(int id, {required String name}) =>
      ItemOfProvider._(argument: (id, name: name), from: this);

  @override
  String toString() => r'itemOfProvider';
}

@JsonPersist()
abstract class _$ItemOfBase extends $AsyncNotifier<Item> {
  late final _$args = ref.$arg as (int, {String name});
  int get id => _$args.$1;
  String get name => _$args.name;

  FutureOr<Item> build(int id, {required String name});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Item>, Item>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Item>, Item>,
              AsyncValue<Item>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, name: _$args.name));
  }
}

@ProviderFor(Primitive)
@JsonPersist()
final primitiveProvider = PrimitiveFamily._();

@JsonPersist()
final class PrimitiveProvider
    extends $AsyncNotifierProvider<Primitive, Set<double>?> {
  PrimitiveProvider._({
    required PrimitiveFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'primitiveProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$primitiveHash();

  @override
  String toString() {
    return r'primitiveProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Primitive create() => Primitive();

  @override
  bool operator ==(Object other) {
    return other is PrimitiveProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$primitiveHash() => r'ed8acb593da60fe35929913b023baec67ac1ccb1';

@JsonPersist()
final class PrimitiveFamily extends $Family
    with
        $ClassFamilyOverride<
          Primitive,
          AsyncValue<Set<double>?>,
          Set<double>?,
          FutureOr<Set<double>?>,
          bool
        > {
  PrimitiveFamily._()
    : super(
        retry: null,
        name: r'primitiveProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  @JsonPersist()
  PrimitiveProvider call(bool only) =>
      PrimitiveProvider._(argument: only, from: this);

  @override
  String toString() => r'primitiveProvider';
}

@JsonPersist()
abstract class _$PrimitiveBase extends $AsyncNotifier<Set<double>?> {
  late final _$args = ref.$arg as bool;
  bool get only => _$args;

  FutureOr<Set<double>?> build(bool only);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Set<double>?>, Set<double>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Set<double>?>, Set<double>?>,
              AsyncValue<Set<double>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(Mine)
@MyPersist()
final mineProvider = MineProvider._();

@MyPersist()
final class MineProvider extends $AsyncNotifierProvider<Mine, num> {
  MineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mineProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mineHash();

  @$internal
  @override
  Mine create() => Mine();
}

String _$mineHash() => r'3be024e157612eb823778fa53bbf6d7c3f54d407';

@MyPersist()
abstract class _$MineBase extends $AsyncNotifier<num> {
  FutureOr<num> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<num>, num>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<num>, num>,
              AsyncValue<num>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

// **************************************************************************
// JsonGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
abstract class _$Items extends _$ItemsBase {
  /// The default key used by [persist].
  String get key {
    const resolvedKey = "Items";
    return resolvedKey;
  }

  /// A variant of [persist], for JSON-specific encoding.
  ///
  /// You can override [key] to customize the key used for storage.
  PersistResult persist(
    FutureOr<Storage<String, String>> storage, {
    String? key,
    String Function(Map<String, List<Item?>> state)? encode,
    Map<String, List<Item?>> Function(String encoded)? decode,
    StorageOptions options = const StorageOptions(),
  }) {
    return NotifierPersistX(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? $jsonCodex.encode,
      decode:
          decode ??
          (encoded) {
            final e = $jsonCodex.decode(encoded);
            return (e as Map).map(
              (k, v) => MapEntry(
                k as String,
                (v as List)
                    .map(
                      (e) => e == null
                          ? null
                          : Item?.fromJson(e as Map<String, Object?>),
                    )
                    .toList(),
              ),
            );
          },
      options: options,
    );
  }
}

abstract class _$ItemOf extends _$ItemOfBase {
  /// The default key used by [persist].
  String get key {
    late final args = (id, name: name);
    late final resolvedKey = 'ItemOf($args)';

    return resolvedKey;
  }

  /// A variant of [persist], for JSON-specific encoding.
  ///
  /// You can override [key] to customize the key used for storage.
  PersistResult persist(
    FutureOr<Storage<String, String>> storage, {
    String? key,
    String Function(Item state)? encode,
    Item Function(String encoded)? decode,
    StorageOptions options = const StorageOptions(),
  }) {
    return NotifierPersistX(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? $jsonCodex.encode,
      decode:
          decode ??
          (encoded) {
            final e = $jsonCodex.decode(encoded);
            return Item.fromJson(e as Map<String, Object?>);
          },
      options: options,
    );
  }
}

abstract class _$Primitive extends _$PrimitiveBase {
  /// The default key used by [persist].
  String get key {
    late final args = only;
    late final resolvedKey = 'Primitive($args)';

    return resolvedKey;
  }

  /// A variant of [persist], for JSON-specific encoding.
  ///
  /// You can override [key] to customize the key used for storage.
  PersistResult persist(
    FutureOr<Storage<String, String>> storage, {
    String? key,
    String Function(Set<double>? state)? encode,
    Set<double>? Function(String encoded)? decode,
    StorageOptions options = const StorageOptions(),
  }) {
    return NotifierPersistX(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? $jsonCodex.encode,
      decode:
          decode ??
          (encoded) {
            final e = $jsonCodex.decode(encoded);
            return e == null
                ? null
                : (e as List).map((e) => e as double).toSet();
          },
      options: options,
    );
  }
}
