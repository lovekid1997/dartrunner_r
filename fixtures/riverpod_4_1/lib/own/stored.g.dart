// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@r.ProviderFor(Items)
@JsonPersist()
final itemsProvider = ItemsProvider._();

@JsonPersist()
final class ItemsProvider extends r.$AsyncNotifierProvider<Items, List<int>> {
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

  @r.$internal
  @override
  Items create() => Items();
}

String _$itemsHash() => r'9adea3577321ba646d78d43c90dfe0fd4281eacd';

@JsonPersist()
abstract class _$ItemsBase extends r.$AsyncNotifier<List<int>> {
  r.FutureOr<List<int>> build();
  @r.$mustCallSuper
  @override
  r.WhenComplete runBuild() {
    final ref = this.ref as r.$Ref<r.AsyncValue<List<int>>, List<int>>;
    final element =
        ref.element
            as r.$ClassProviderElement<
              r.AnyNotifier<r.AsyncValue<List<int>>, List<int>>,
              r.AsyncValue<List<int>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@r.ProviderFor(ItemOf)
@JsonPersist()
final itemOfProvider = ItemOfFamily._();

@JsonPersist()
final class ItemOfProvider extends r.$NotifierProvider<ItemOf, int> {
  ItemOfProvider._({
    required ItemOfFamily super.from,
    required int super.argument,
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
        '($argument)';
  }

  @r.$internal
  @override
  ItemOf create() => ItemOf();

  /// {@macro riverpod.override_with_value}
  r.Override overrideWithValue(int value) {
    return r.$ProviderOverride(
      origin: this,
      providerOverride: r.$SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ItemOfProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemOfHash() => r'4fd9e77a5774d51bc86bd1bf71ff0d80c7c6625d';

@JsonPersist()
final class ItemOfFamily extends r.$Family
    with r.$ClassFamilyOverride<ItemOf, int, int, int, int> {
  ItemOfFamily._()
    : super(
        retry: null,
        name: r'itemOfProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  @JsonPersist()
  ItemOfProvider call(int id) => ItemOfProvider._(argument: id, from: this);

  @override
  String toString() => r'itemOfProvider';
}

@JsonPersist()
abstract class _$ItemOfBase extends r.$Notifier<int> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  int build(int id);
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
    return element.handleCreate(ref, () => build(_$args));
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
  persist.PersistResult persist(
    r.FutureOr<persist.Storage<String, String>> storage, {
    String? key,
    String Function(List<int> state)? encode,
    List<int> Function(String encoded)? decode,
    persist.StorageOptions options = const persist.StorageOptions(),
  }) {
    return persist.NotifierPersistX(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? $jsonCodex.encode,
      decode:
          decode ??
          (encoded) {
            final e = $jsonCodex.decode(encoded);
            return (e as List).map((e) => e as int).toList();
          },
      options: options,
    );
  }
}

abstract class _$ItemOf extends _$ItemOfBase {
  /// The default key used by [persist].
  String get key {
    late final args = id;
    late final resolvedKey = 'ItemOf($args)';

    return resolvedKey;
  }

  /// A variant of [persist], for JSON-specific encoding.
  ///
  /// You can override [key] to customize the key used for storage.
  persist.PersistResult persist(
    r.FutureOr<persist.Storage<String, String>> storage, {
    String? key,
    String Function(int state)? encode,
    int Function(String encoded)? decode,
    persist.StorageOptions options = const persist.StorageOptions(),
  }) {
    return persist.NotifierPersistX(this).persist<String, String>(
      storage,
      key: key ?? this.key,
      encode: encode ?? $jsonCodex.encode,
      decode:
          decode ??
          (encoded) {
            final e = $jsonCodex.decode(encoded);
            return e as int;
          },
      options: options,
    );
  }
}
