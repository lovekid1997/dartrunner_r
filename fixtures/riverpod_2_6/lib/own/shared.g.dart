// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
      name: json['name'] as String,
    );

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$itemHash() => r'639856fc0d09f07518877754b593c52d0c94c196';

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

/// See also [item].
@ProviderFor(item)
const itemProvider = ItemFamily();

/// See also [item].
class ItemFamily extends Family<AsyncValue<Item>> {
  /// See also [item].
  const ItemFamily();

  /// See also [item].
  ItemProvider call(
    Item other,
  ) {
    return ItemProvider(
      other,
    );
  }

  @override
  ItemProvider getProviderOverride(
    covariant ItemProvider provider,
  ) {
    return call(
      provider.other,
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
  String? get name => r'itemProvider';
}

/// See also [item].
class ItemProvider extends AutoDisposeFutureProvider<Item> {
  /// See also [item].
  ItemProvider(
    Item other,
  ) : this._internal(
          (ref) => item(
            ref as ItemRef,
            other,
          ),
          from: itemProvider,
          name: r'itemProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product') ? null : _$itemHash,
          dependencies: ItemFamily._dependencies,
          allTransitiveDependencies: ItemFamily._allTransitiveDependencies,
          other: other,
        );

  ItemProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.other,
  }) : super.internal();

  final Item other;

  @override
  Override overrideWith(
    FutureOr<Item> Function(ItemRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ItemProvider._internal(
        (ref) => create(ref as ItemRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        other: other,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Item> createElement() {
    return _ItemProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemProvider && other.other == other;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, other.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ItemRef on AutoDisposeFutureProviderRef<Item> {
  /// The parameter `other` of this provider.
  Item get other;
}

class _ItemProviderElement extends AutoDisposeFutureProviderElement<Item>
    with ItemRef {
  _ItemProviderElement(super.provider);

  @override
  Item get other => (origin as ItemProvider).other;
}

String _$itemsHash() => r'0c3064e98714cd38e999ee52eb29ac148c3b1e79';

abstract class _$Items extends BuildlessAutoDisposeNotifier<List<Item>> {
  late final InvalidType hidden;
  late final Item initial;

  List<Item> build(
    InvalidType hidden, [
    Item initial = const Item(name: 'x'),
  ]);
}

/// See also [Items].
@ProviderFor(Items)
const itemsProvider = ItemsFamily();

/// See also [Items].
class ItemsFamily extends Family<List<Item>> {
  /// See also [Items].
  const ItemsFamily();

  /// See also [Items].
  ItemsProvider call(
    InvalidType hidden, [
    Item initial = const Item(name: 'x'),
  ]) {
    return ItemsProvider(
      hidden,
      initial,
    );
  }

  @override
  ItemsProvider getProviderOverride(
    covariant ItemsProvider provider,
  ) {
    return call(
      provider.hidden,
      provider.initial,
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
  String? get name => r'itemsProvider';
}

/// See also [Items].
class ItemsProvider extends AutoDisposeNotifierProviderImpl<Items, List<Item>> {
  /// See also [Items].
  ItemsProvider(
    InvalidType hidden, [
    Item initial = const Item(name: 'x'),
  ]) : this._internal(
          () => Items()
            ..hidden = hidden
            ..initial = initial,
          from: itemsProvider,
          name: r'itemsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$itemsHash,
          dependencies: ItemsFamily._dependencies,
          allTransitiveDependencies: ItemsFamily._allTransitiveDependencies,
          hidden: hidden,
          initial: initial,
        );

  ItemsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.hidden,
    required this.initial,
  }) : super.internal();

  final InvalidType hidden;
  final Item initial;

  @override
  List<Item> runNotifierBuild(
    covariant Items notifier,
  ) {
    return notifier.build(
      hidden,
      initial,
    );
  }

  @override
  Override overrideWith(Items Function() create) {
    return ProviderOverride(
      origin: this,
      override: ItemsProvider._internal(
        () => create()
          ..hidden = hidden
          ..initial = initial,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        hidden: hidden,
        initial: initial,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<Items, List<Item>> createElement() {
    return _ItemsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemsProvider &&
        other.hidden == hidden &&
        other.initial == initial;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, hidden.hashCode);
    hash = _SystemHash.combine(hash, initial.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ItemsRef on AutoDisposeNotifierProviderRef<List<Item>> {
  /// The parameter `hidden` of this provider.
  InvalidType get hidden;

  /// The parameter `initial` of this provider.
  Item get initial;
}

class _ItemsProviderElement
    extends AutoDisposeNotifierProviderElement<Items, List<Item>>
    with ItemsRef {
  _ItemsProviderElement(super.provider);

  @override
  InvalidType get hidden => (origin as ItemsProvider).hidden;
  @override
  Item get initial => (origin as ItemsProvider).initial;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
