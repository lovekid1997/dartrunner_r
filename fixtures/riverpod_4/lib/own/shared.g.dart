// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) =>
    Item(name: json['name'] as String);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'name': instance.name,
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(item)
final itemProvider = ItemFamily._();

final class ItemProvider
    extends $FunctionalProvider<AsyncValue<Item>, Item, FutureOr<Item>>
    with $FutureModifier<Item>, $FutureProvider<Item> {
  ItemProvider._({required ItemFamily super.from, required Item super.argument})
    : super(
        retry: null,
        name: r'itemProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$itemHash();

  @override
  String toString() {
    return r'itemProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Item> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Item> create(Ref ref) {
    final argument = this.argument as Item;
    return item(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ItemProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemHash() => r'639856fc0d09f07518877754b593c52d0c94c196';

final class ItemFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Item>, Item> {
  ItemFamily._()
    : super(
        retry: null,
        name: r'itemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemProvider call(Item other) => ItemProvider._(argument: other, from: this);

  @override
  String toString() => r'itemProvider';
}

@ProviderFor(Items)
final itemsProvider = ItemsFamily._();

final class ItemsProvider extends $NotifierProvider<Items, List<Item>> {
  ItemsProvider._({
    required ItemsFamily super.from,
    required Item super.argument,
  }) : super(
         retry: null,
         name: r'itemsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$itemsHash();

  @override
  String toString() {
    return r'itemsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Items create() => Items();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Item> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Item>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ItemsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$itemsHash() => r'8262a10ecdad3f829c4ecff40db2aa5814dd80fb';

final class ItemsFamily extends $Family
    with $ClassFamilyOverride<Items, List<Item>, List<Item>, List<Item>, Item> {
  ItemsFamily._()
    : super(
        retry: null,
        name: r'itemsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ItemsProvider call([Item initial = const Item(name: 'x')]) =>
      ItemsProvider._(argument: initial, from: this);

  @override
  String toString() => r'itemsProvider';
}

abstract class _$Items extends $Notifier<List<Item>> {
  late final _$args = ref.$arg as Item;
  Item get initial => _$args;

  List<Item> build([Item initial = const Item(name: 'x')]);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Item>, List<Item>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Item>, List<Item>>,
              List<Item>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
