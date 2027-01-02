// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'primary_json.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Item {


/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCopyWith<Item> get copyWith => _$ItemCopyWithImpl<Item>(this as Item, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Item&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Item;
  return Object.hash(runtimeType,_this.id,_this.name,_this.level);
}

@override
String toString() {
  final _this = this as Item;
  return 'Item(id: ${_this.id}, name: ${_this.name}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $ItemCopyWith<$Res>  {
  factory $ItemCopyWith(Item value, $Res Function(Item) _then) = _$ItemCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'n') String? name, Level level
});




}
/// @nodoc
class _$ItemCopyWithImpl<$Res>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._self, this._then);

  final Item _self;
  final $Res Function(Item) _then;

/// Create a copy of Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? level = null,}) {
  return _then(Item(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as Level,
  ));
}

}


/// Adds pattern-matching-related methods to [Item].
extension ItemPatterns on Item {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

Event _$EventFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'added':
          return Added.fromJson(
            json
          );
                case 'removed':
          return Removed.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'Event',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$Event {



  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Event;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Event&&(identical(other.by, _this.by) || other.by == _this.by)&&(identical(other.at, _this.at) || other.at == _this.at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Event;
  return Object.hash(runtimeType,_this.by,_this.at);
}

@override
String toString() {
  final _this = this as Event;
  return 'Event(by: ${_this.by}, at: ${_this.at})';
}


}

/// @nodoc
class $EventCopyWith<$Res>  {
$EventCopyWith(Event _, $Res Function(Event) __);
}


/// Adds pattern-matching-related methods to [Event].
extension EventPatterns on Event {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Added value)?  added,TResult Function( Removed value)?  removed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Added() when added != null:
return added(_that);case Removed() when removed != null:
return removed(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Added value)  added,required TResult Function( Removed value)  removed,}){
final _that = this;
switch (_that) {
case Added():
return added(_that);case Removed():
return removed(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Added value)?  added,TResult? Function( Removed value)?  removed,}){
final _that = this;
switch (_that) {
case Added() when added != null:
return added(_that);case Removed() when removed != null:
return removed(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Item item,  String by)?  added,TResult Function( int id,  DateTime? at)?  removed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Added() when added != null:
return added(_that.item,_that.by);case Removed() when removed != null:
return removed(_that.id,_that.at);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Item item,  String by)  added,required TResult Function( int id,  DateTime? at)  removed,}) {final _that = this;
switch (_that) {
case Added():
return added(_that.item,_that.by);case Removed():
return removed(_that.id,_that.at);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Item item,  String by)?  added,TResult? Function( int id,  DateTime? at)?  removed,}) {final _that = this;
switch (_that) {
case Added() when added != null:
return added(_that.item,_that.by);case Removed() when removed != null:
return removed(_that.id,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class Added extends Event {
   Added(this.item, { String by = "you",  String? $type}): $type = $type ?? 'added',super._(by: by);
  factory Added.fromJson(Map<String, dynamic> json) => _$AddedFromJson(json);

 final  Item item;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddedCopyWith<Added> get copyWith => _$AddedCopyWithImpl<Added>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Added&&(identical(other.item, item) || other.item == item)&&(identical(other.by, by) || other.by == by));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item,by);
}

@override
String toString() {
    return 'Event.added(item: $item, by: $by)';
}


}

/// @nodoc
abstract mixin class $AddedCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory $AddedCopyWith(Added value, $Res Function(Added) _then) = _$AddedCopyWithImpl;
@useResult
$Res call({
 Item item, String by
});


$ItemCopyWith<$Res> get item;

}
/// @nodoc
class _$AddedCopyWithImpl<$Res>
    implements $AddedCopyWith<$Res> {
  _$AddedCopyWithImpl(this._self, this._then);

  final Added _self;
  final $Res Function(Added) _then;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,Object? by = null,}) {
  return _then(Added(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,by: null == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
@JsonSerializable()

class Removed extends Event {
   Removed(this.id, { DateTime? at,  String? $type}): $type = $type ?? 'removed',super._(at: at);
  factory Removed.fromJson(Map<String, dynamic> json) => _$RemovedFromJson(json);

 final  int id;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemovedCopyWith<Removed> get copyWith => _$RemovedCopyWithImpl<Removed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemovedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Removed&&(identical(other.id, id) || other.id == id)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,at);
}

@override
String toString() {
    return 'Event.removed(id: $id, at: $at)';
}


}

/// @nodoc
abstract mixin class $RemovedCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory $RemovedCopyWith(Removed value, $Res Function(Removed) _then) = _$RemovedCopyWithImpl;
@useResult
$Res call({
 int id, DateTime? at
});




}
/// @nodoc
class _$RemovedCopyWithImpl<$Res>
    implements $RemovedCopyWith<$Res> {
  _$RemovedCopyWithImpl(this._self, this._then);

  final Removed _self;
  final $Res Function(Removed) _then;

/// Create a copy of Event
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? at = freezed,}) {
  return _then(Removed(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Order {

 Item get item; List<Item> get others; Level get level;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.item, _this.item) || other.item == _this.item)&&const DeepCollectionEquality().equals(other.others, _this.others)&&(identical(other.level, _this.level) || other.level == _this.level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Order;
  return Object.hash(runtimeType,_this.item,const DeepCollectionEquality().hash(_this.others),_this.level);
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(item: ${_this.item}, others: ${_this.others}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 Item item, List<Item> others, Level level
});


$ItemCopyWith<$Res> get item;

}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? others = null,Object? level = null,}) {
  return _then(Order(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as List<Item>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as Level,
  ));
}
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Item item,  List<Item> others,  Level level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.item,_that.others,_that.level);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Item item,  List<Item> others,  Level level)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.item,_that.others,_that.level);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Item item,  List<Item> others,  Level level)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.item,_that.others,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order implements Order {
  const _Order(this.item,  List<Item> others, {this.level = Level.high}): _others = others;
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override final  Item item;
 final  List<Item> _others;
@override List<Item> get others {
  if (_others is EqualUnmodifiableListView) return _others;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_others);
}

@override@JsonKey() final  Level level;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.others, _others)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_others),level);
}

@override
String toString() {
    return 'Order(item: $item, others: $others, level: $level)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 Item item, List<Item> others, Level level
});


@override $ItemCopyWith<$Res> get item;

}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? others = null,Object? level = null,}) {
  return _then(_Order(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,null == others ? _self._others : others // ignore: cast_nullable_to_non_nullable
as List<Item>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as Level,
  ));
}

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc
mixin _$Shown {

 Inner get inner; Leaf get leaf;
/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShownCopyWith<Shown> get copyWith => _$ShownCopyWithImpl<Shown>(this as Shown, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Shown;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shown&&(identical(other.inner, _this.inner) || other.inner == _this.inner)&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf));
}


@override
int get hashCode {
  final _this = this as Shown;
  return Object.hash(runtimeType,_this.inner,_this.leaf);
}

@override
String toString() {
  final _this = this as Shown;
  return 'Shown(inner: ${_this.inner}, leaf: ${_this.leaf})';
}


}

/// @nodoc
abstract mixin class $ShownCopyWith<$Res>  {
  factory $ShownCopyWith(Shown value, $Res Function(Shown) _then) = _$ShownCopyWithImpl;
@useResult
$Res call({
 Inner inner, Leaf leaf
});


$InnerCopyWith<$Res> get inner;$LeafCopyWith<$Res> get leaf;

}
/// @nodoc
class _$ShownCopyWithImpl<$Res>
    implements $ShownCopyWith<$Res> {
  _$ShownCopyWithImpl(this._self, this._then);

  final Shown _self;
  final $Res Function(Shown) _then;

/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inner = null,Object? leaf = null,}) {
  return _then(Shown(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}
/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res> get inner {
  
  return $InnerCopyWith<$Res>(_self.inner, (value) {
    return _then(_self.copyWith(inner: value));
  });
}/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}
}


/// Adds pattern-matching-related methods to [Shown].
extension ShownPatterns on Shown {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Shown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Shown() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Shown value)  $default,){
final _that = this;
switch (_that) {
case _Shown():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Shown value)?  $default,){
final _that = this;
switch (_that) {
case _Shown() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Inner inner,  Leaf leaf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Shown() when $default != null:
return $default(_that.inner,_that.leaf);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Inner inner,  Leaf leaf)  $default,) {final _that = this;
switch (_that) {
case _Shown():
return $default(_that.inner,_that.leaf);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Inner inner,  Leaf leaf)?  $default,) {final _that = this;
switch (_that) {
case _Shown() when $default != null:
return $default(_that.inner,_that.leaf);case _:
  return null;

}
}

}

/// @nodoc


class _Shown implements Shown {
  const _Shown(this.inner, this.leaf);
  

@override final  Inner inner;
@override final  Leaf leaf;

/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShownCopyWith<_Shown> get copyWith => __$ShownCopyWithImpl<_Shown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Shown&&(identical(other.inner, inner) || other.inner == inner)&&(identical(other.leaf, leaf) || other.leaf == leaf));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inner,leaf);
}

@override
String toString() {
    return 'Shown(inner: $inner, leaf: $leaf)';
}


}

/// @nodoc
abstract mixin class _$ShownCopyWith<$Res> implements $ShownCopyWith<$Res> {
  factory _$ShownCopyWith(_Shown value, $Res Function(_Shown) _then) = __$ShownCopyWithImpl;
@override @useResult
$Res call({
 Inner inner, Leaf leaf
});


@override $InnerCopyWith<$Res> get inner;@override $LeafCopyWith<$Res> get leaf;

}
/// @nodoc
class __$ShownCopyWithImpl<$Res>
    implements _$ShownCopyWith<$Res> {
  __$ShownCopyWithImpl(this._self, this._then);

  final _Shown _self;
  final $Res Function(_Shown) _then;

/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inner = null,Object? leaf = null,}) {
  return _then(_Shown(
null == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner,null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf,
  ));
}

/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res> get inner {
  
  return $InnerCopyWith<$Res>(_self.inner, (value) {
    return _then(_self.copyWith(inner: value));
  });
}/// Create a copy of Shown
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}
}

// dart format on
