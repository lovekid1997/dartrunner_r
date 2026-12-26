// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deep_copies.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Deep {

 d.Leaf get leaf; d.Leaf? get maybe; LeafAlias get alias; LeafAlias? get maybeAlias; BoxOf<int> get boxAlias; d.Box<d.Leaf> get box; d.Box<Map<String, d.Leaf?>>? get nested; d.NoCopy get none; d.Both get both; d.Both? get maybeBoth; Deep? get self; List<d.Leaf> get list;
/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCopyWith<Deep> get copyWith => _$DeepCopyWithImpl<Deep>(this as Deep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Deep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Deep&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf)&&(identical(other.maybe, _this.maybe) || other.maybe == _this.maybe)&&(identical(other.alias, _this.alias) || other.alias == _this.alias)&&(identical(other.maybeAlias, _this.maybeAlias) || other.maybeAlias == _this.maybeAlias)&&(identical(other.boxAlias, _this.boxAlias) || other.boxAlias == _this.boxAlias)&&(identical(other.box, _this.box) || other.box == _this.box)&&(identical(other.nested, _this.nested) || other.nested == _this.nested)&&(identical(other.none, _this.none) || other.none == _this.none)&&(identical(other.both, _this.both) || other.both == _this.both)&&(identical(other.maybeBoth, _this.maybeBoth) || other.maybeBoth == _this.maybeBoth)&&(identical(other.self, _this.self) || other.self == _this.self)&&const DeepCollectionEquality().equals(other.list, _this.list));
}


@override
int get hashCode {
  final _this = this as Deep;
  return Object.hash(runtimeType,_this.leaf,_this.maybe,_this.alias,_this.maybeAlias,_this.boxAlias,_this.box,_this.nested,_this.none,_this.both,_this.maybeBoth,_this.self,const DeepCollectionEquality().hash(_this.list));
}

@override
String toString() {
  final _this = this as Deep;
  return 'Deep(leaf: ${_this.leaf}, maybe: ${_this.maybe}, alias: ${_this.alias}, maybeAlias: ${_this.maybeAlias}, boxAlias: ${_this.boxAlias}, box: ${_this.box}, nested: ${_this.nested}, none: ${_this.none}, both: ${_this.both}, maybeBoth: ${_this.maybeBoth}, self: ${_this.self}, list: ${_this.list})';
}


}

/// @nodoc
abstract mixin class $DeepCopyWith<$Res>  {
  factory $DeepCopyWith(Deep value, $Res Function(Deep) _then) = _$DeepCopyWithImpl;
@useResult
$Res call({
 d.Leaf leaf, d.Leaf? maybe, LeafAlias alias, LeafAlias? maybeAlias, BoxOf<int> boxAlias, d.Box<d.Leaf> box, d.Box<Map<String, d.Leaf?>>? nested, d.NoCopy none, d.Both both, d.Both? maybeBoth, Deep? self, List<d.Leaf> list
});


$LeafCopyWith<$Res> get leaf;$LeafCopyWith<$Res>? get maybe;$LeafCopyWith<$Res> get alias;$LeafCopyWith<$Res>? get maybeAlias;$BoxCopyWith<List<int>, $Res> get boxAlias;$BoxCopyWith<Leaf, $Res> get box;$BoxCopyWith<Map<String, Leaf?>, $Res>? get nested;$BothCopyWith<$Res> get both;$BothCopyWith<$Res>? get maybeBoth;$DeepCopyWith<$Res>? get self;

}
/// @nodoc
class _$DeepCopyWithImpl<$Res>
    implements $DeepCopyWith<$Res> {
  _$DeepCopyWithImpl(this._self, this._then);

  final Deep _self;
  final $Res Function(Deep) _then;

/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaf = null,Object? maybe = freezed,Object? alias = null,Object? maybeAlias = freezed,Object? boxAlias = null,Object? box = null,Object? nested = freezed,Object? none = null,Object? both = null,Object? maybeBoth = freezed,Object? self = freezed,Object? list = null,}) {
  return _then(Deep(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf,freezed == maybe ? _self.maybe : maybe // ignore: cast_nullable_to_non_nullable
as d.Leaf?,null == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as LeafAlias,freezed == maybeAlias ? _self.maybeAlias : maybeAlias // ignore: cast_nullable_to_non_nullable
as LeafAlias?,null == boxAlias ? _self.boxAlias : boxAlias // ignore: cast_nullable_to_non_nullable
as BoxOf<int>,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as d.Box<d.Leaf>,nested: freezed == nested ? _self.nested : nested // ignore: cast_nullable_to_non_nullable
as d.Box<Map<String, d.Leaf?>>?,none: null == none ? _self.none : none // ignore: cast_nullable_to_non_nullable
as d.NoCopy,both: null == both ? _self.both : both // ignore: cast_nullable_to_non_nullable
as d.Both,maybeBoth: freezed == maybeBoth ? _self.maybeBoth : maybeBoth // ignore: cast_nullable_to_non_nullable
as d.Both?,self: freezed == self ? _self.self : self // ignore: cast_nullable_to_non_nullable
as Deep?,list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<d.Leaf>,
  ));
}
/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get maybe {
    if (_self.maybe == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.maybe!, (value) {
    return _then(_self.copyWith(maybe: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get alias {
  
  return $LeafCopyWith<$Res>(_self.alias, (value) {
    return _then(_self.copyWith(alias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get maybeAlias {
    if (_self.maybeAlias == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.maybeAlias!, (value) {
    return _then(_self.copyWith(maybeAlias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<List<int>, $Res> get boxAlias {
  
  return $BoxCopyWith<List<int>, $Res>(_self.boxAlias, (value) {
    return _then(_self.copyWith(boxAlias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<Leaf, $Res> get box {
  
  return $BoxCopyWith<Leaf, $Res>(_self.box, (value) {
    return _then(_self.copyWith(box: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<Map<String, Leaf?>, $Res>? get nested {
    if (_self.nested == null) {
    return null;
  }

  return $BoxCopyWith<Map<String, Leaf?>, $Res>(_self.nested!, (value) {
    return _then(_self.copyWith(nested: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BothCopyWith<$Res> get both {
  
  return $BothCopyWith<$Res>(_self.both, (value) {
    return _then(_self.copyWith(both: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BothCopyWith<$Res>? get maybeBoth {
    if (_self.maybeBoth == null) {
    return null;
  }

  return $BothCopyWith<$Res>(_self.maybeBoth!, (value) {
    return _then(_self.copyWith(maybeBoth: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeepCopyWith<$Res>? get self {
    if (_self.self == null) {
    return null;
  }

  return $DeepCopyWith<$Res>(_self.self!, (value) {
    return _then(_self.copyWith(self: value));
  });
}
}


/// Adds pattern-matching-related methods to [Deep].
extension DeepPatterns on Deep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Deep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Deep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Deep value)  $default,){
final _that = this;
switch (_that) {
case _Deep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Deep value)?  $default,){
final _that = this;
switch (_that) {
case _Deep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( d.Leaf leaf,  d.Leaf? maybe,  LeafAlias alias,  LeafAlias? maybeAlias,  BoxOf<int> boxAlias,  d.Box<d.Leaf> box,  d.Box<Map<String, d.Leaf?>>? nested,  d.NoCopy none,  d.Both both,  d.Both? maybeBoth,  Deep? self,  List<d.Leaf> list)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Deep() when $default != null:
return $default(_that.leaf,_that.maybe,_that.alias,_that.maybeAlias,_that.boxAlias,_that.box,_that.nested,_that.none,_that.both,_that.maybeBoth,_that.self,_that.list);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( d.Leaf leaf,  d.Leaf? maybe,  LeafAlias alias,  LeafAlias? maybeAlias,  BoxOf<int> boxAlias,  d.Box<d.Leaf> box,  d.Box<Map<String, d.Leaf?>>? nested,  d.NoCopy none,  d.Both both,  d.Both? maybeBoth,  Deep? self,  List<d.Leaf> list)  $default,) {final _that = this;
switch (_that) {
case _Deep():
return $default(_that.leaf,_that.maybe,_that.alias,_that.maybeAlias,_that.boxAlias,_that.box,_that.nested,_that.none,_that.both,_that.maybeBoth,_that.self,_that.list);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( d.Leaf leaf,  d.Leaf? maybe,  LeafAlias alias,  LeafAlias? maybeAlias,  BoxOf<int> boxAlias,  d.Box<d.Leaf> box,  d.Box<Map<String, d.Leaf?>>? nested,  d.NoCopy none,  d.Both both,  d.Both? maybeBoth,  Deep? self,  List<d.Leaf> list)?  $default,) {final _that = this;
switch (_that) {
case _Deep() when $default != null:
return $default(_that.leaf,_that.maybe,_that.alias,_that.maybeAlias,_that.boxAlias,_that.box,_that.nested,_that.none,_that.both,_that.maybeBoth,_that.self,_that.list);case _:
  return null;

}
}

}

/// @nodoc


class _Deep implements Deep {
  const _Deep(this.leaf, this.maybe, this.alias, this.maybeAlias, this.boxAlias, {required this.box, this.nested, required this.none, required this.both, this.maybeBoth, required this.self, required  List<d.Leaf> list}): _list = list;
  

@override final  d.Leaf leaf;
@override final  d.Leaf? maybe;
@override final  LeafAlias alias;
@override final  LeafAlias? maybeAlias;
@override final  BoxOf<int> boxAlias;
@override final  d.Box<d.Leaf> box;
@override final  d.Box<Map<String, d.Leaf?>>? nested;
@override final  d.NoCopy none;
@override final  d.Both both;
@override final  d.Both? maybeBoth;
@override final  Deep? self;
 final  List<d.Leaf> _list;
@override List<d.Leaf> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}


/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeepCopyWith<_Deep> get copyWith => __$DeepCopyWithImpl<_Deep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Deep&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.maybe, maybe) || other.maybe == maybe)&&(identical(other.alias, alias) || other.alias == alias)&&(identical(other.maybeAlias, maybeAlias) || other.maybeAlias == maybeAlias)&&(identical(other.boxAlias, boxAlias) || other.boxAlias == boxAlias)&&(identical(other.box, box) || other.box == box)&&(identical(other.nested, nested) || other.nested == nested)&&(identical(other.none, none) || other.none == none)&&(identical(other.both, both) || other.both == both)&&(identical(other.maybeBoth, maybeBoth) || other.maybeBoth == maybeBoth)&&(identical(other.self, self) || other.self == self)&&const DeepCollectionEquality().equals(other.list, _list));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf,maybe,alias,maybeAlias,boxAlias,box,nested,none,both,maybeBoth,self,const DeepCollectionEquality().hash(_list));
}

@override
String toString() {
    return 'Deep(leaf: $leaf, maybe: $maybe, alias: $alias, maybeAlias: $maybeAlias, boxAlias: $boxAlias, box: $box, nested: $nested, none: $none, both: $both, maybeBoth: $maybeBoth, self: $self, list: $list)';
}


}

/// @nodoc
abstract mixin class _$DeepCopyWith<$Res> implements $DeepCopyWith<$Res> {
  factory _$DeepCopyWith(_Deep value, $Res Function(_Deep) _then) = __$DeepCopyWithImpl;
@override @useResult
$Res call({
 d.Leaf leaf, d.Leaf? maybe, LeafAlias alias, LeafAlias? maybeAlias, BoxOf<int> boxAlias, d.Box<d.Leaf> box, d.Box<Map<String, d.Leaf?>>? nested, d.NoCopy none, d.Both both, d.Both? maybeBoth, Deep? self, List<d.Leaf> list
});


@override $LeafCopyWith<$Res> get leaf;@override $LeafCopyWith<$Res>? get maybe;@override $LeafCopyWith<$Res> get alias;@override $LeafCopyWith<$Res>? get maybeAlias;@override $BoxCopyWith<List<int>, $Res> get boxAlias;@override $BoxCopyWith<Leaf, $Res> get box;@override $BoxCopyWith<Map<String, Leaf?>, $Res>? get nested;@override $BothCopyWith<$Res> get both;@override $BothCopyWith<$Res>? get maybeBoth;@override $DeepCopyWith<$Res>? get self;

}
/// @nodoc
class __$DeepCopyWithImpl<$Res>
    implements _$DeepCopyWith<$Res> {
  __$DeepCopyWithImpl(this._self, this._then);

  final _Deep _self;
  final $Res Function(_Deep) _then;

/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = null,Object? maybe = freezed,Object? alias = null,Object? maybeAlias = freezed,Object? boxAlias = null,Object? box = null,Object? nested = freezed,Object? none = null,Object? both = null,Object? maybeBoth = freezed,Object? self = freezed,Object? list = null,}) {
  return _then(_Deep(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf,freezed == maybe ? _self.maybe : maybe // ignore: cast_nullable_to_non_nullable
as d.Leaf?,null == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as LeafAlias,freezed == maybeAlias ? _self.maybeAlias : maybeAlias // ignore: cast_nullable_to_non_nullable
as LeafAlias?,null == boxAlias ? _self.boxAlias : boxAlias // ignore: cast_nullable_to_non_nullable
as BoxOf<int>,box: null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as d.Box<d.Leaf>,nested: freezed == nested ? _self.nested : nested // ignore: cast_nullable_to_non_nullable
as d.Box<Map<String, d.Leaf?>>?,none: null == none ? _self.none : none // ignore: cast_nullable_to_non_nullable
as d.NoCopy,both: null == both ? _self.both : both // ignore: cast_nullable_to_non_nullable
as d.Both,maybeBoth: freezed == maybeBoth ? _self.maybeBoth : maybeBoth // ignore: cast_nullable_to_non_nullable
as d.Both?,self: freezed == self ? _self.self : self // ignore: cast_nullable_to_non_nullable
as Deep?,list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<d.Leaf>,
  ));
}

/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get maybe {
    if (_self.maybe == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.maybe!, (value) {
    return _then(_self.copyWith(maybe: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get alias {
  
  return $LeafCopyWith<$Res>(_self.alias, (value) {
    return _then(_self.copyWith(alias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get maybeAlias {
    if (_self.maybeAlias == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.maybeAlias!, (value) {
    return _then(_self.copyWith(maybeAlias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<List<int>, $Res> get boxAlias {
  
  return $BoxCopyWith<List<int>, $Res>(_self.boxAlias, (value) {
    return _then(_self.copyWith(boxAlias: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<Leaf, $Res> get box {
  
  return $BoxCopyWith<Leaf, $Res>(_self.box, (value) {
    return _then(_self.copyWith(box: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<Map<String, Leaf?>, $Res>? get nested {
    if (_self.nested == null) {
    return null;
  }

  return $BoxCopyWith<Map<String, Leaf?>, $Res>(_self.nested!, (value) {
    return _then(_self.copyWith(nested: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BothCopyWith<$Res> get both {
  
  return $BothCopyWith<$Res>(_self.both, (value) {
    return _then(_self.copyWith(both: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BothCopyWith<$Res>? get maybeBoth {
    if (_self.maybeBoth == null) {
    return null;
  }

  return $BothCopyWith<$Res>(_self.maybeBoth!, (value) {
    return _then(_self.copyWith(maybeBoth: value));
  });
}/// Create a copy of Deep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeepCopyWith<$Res>? get self {
    if (_self.self == null) {
    return null;
  }

  return $DeepCopyWith<$Res>(_self.self!, (value) {
    return _then(_self.copyWith(self: value));
  });
}
}

/// @nodoc
mixin _$DeepUnion<T extends Object> {

 d.Leaf? get leaf; d.Box<T>? get box;
/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepUnionCopyWith<T, DeepUnion<T>> get copyWith => _$DeepUnionCopyWithImpl<T, DeepUnion<T>>(this as DeepUnion<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeepUnion<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepUnion<T>&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf)&&(identical(other.box, _this.box) || other.box == _this.box));
}


@override
int get hashCode {
  final _this = this as DeepUnion<T>;
  return Object.hash(runtimeType,_this.leaf,_this.box);
}

@override
String toString() {
  final _this = this as DeepUnion<T>;
  return 'DeepUnion<$T>(leaf: ${_this.leaf}, box: ${_this.box})';
}


}

/// @nodoc
abstract mixin class $DeepUnionCopyWith<T extends Object,$Res>  {
  factory $DeepUnionCopyWith(DeepUnion<T> value, $Res Function(DeepUnion<T>) _then) = _$DeepUnionCopyWithImpl;
@useResult
$Res call({
 d.Leaf leaf, d.Box<T> box
});


$LeafCopyWith<$Res>? get leaf;$BoxCopyWith<T, $Res>? get box;

}
/// @nodoc
class _$DeepUnionCopyWithImpl<T extends Object,$Res>
    implements $DeepUnionCopyWith<T, $Res> {
  _$DeepUnionCopyWithImpl(this._self, this._then);

  final DeepUnion<T> _self;
  final $Res Function(DeepUnion<T>) _then;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaf = null,Object? box = null,}) {
  return _then(_self.copyWith(
leaf: null == leaf ? _self.leaf! : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf,box: null == box ? _self.box! : box // ignore: cast_nullable_to_non_nullable
as d.Box<T>,
  ));
}
/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get leaf {
    if (_self.leaf == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.leaf!, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<T, $Res>? get box {
    if (_self.box == null) {
    return null;
  }

  return $BoxCopyWith<T, $Res>(_self.box!, (value) {
    return _then(_self.copyWith(box: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeepUnion].
extension DeepUnionPatterns<T extends Object> on DeepUnion<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeepA<T> value)?  a,TResult Function( DeepB<T> value)?  b,TResult Function( DeepC<T> value)?  c,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeepA() when a != null:
return a(_that);case DeepB() when b != null:
return b(_that);case DeepC() when c != null:
return c(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeepA<T> value)  a,required TResult Function( DeepB<T> value)  b,required TResult Function( DeepC<T> value)  c,}){
final _that = this;
switch (_that) {
case DeepA():
return a(_that);case DeepB():
return b(_that);case DeepC():
return c(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeepA<T> value)?  a,TResult? Function( DeepB<T> value)?  b,TResult? Function( DeepC<T> value)?  c,}){
final _that = this;
switch (_that) {
case DeepA() when a != null:
return a(_that);case DeepB() when b != null:
return b(_that);case DeepC() when c != null:
return c(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( d.Leaf leaf,  d.Box<T> box)?  a,TResult Function( d.Leaf leaf,  d.Box<T>? box)?  b,TResult Function( d.Leaf? leaf,  d.Box<T> box,  int c)?  c,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeepA() when a != null:
return a(_that.leaf,_that.box);case DeepB() when b != null:
return b(_that.leaf,_that.box);case DeepC() when c != null:
return c(_that.leaf,_that.box,_that.c);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( d.Leaf leaf,  d.Box<T> box)  a,required TResult Function( d.Leaf leaf,  d.Box<T>? box)  b,required TResult Function( d.Leaf? leaf,  d.Box<T> box,  int c)  c,}) {final _that = this;
switch (_that) {
case DeepA():
return a(_that.leaf,_that.box);case DeepB():
return b(_that.leaf,_that.box);case DeepC():
return c(_that.leaf,_that.box,_that.c);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( d.Leaf leaf,  d.Box<T> box)?  a,TResult? Function( d.Leaf leaf,  d.Box<T>? box)?  b,TResult? Function( d.Leaf? leaf,  d.Box<T> box,  int c)?  c,}) {final _that = this;
switch (_that) {
case DeepA() when a != null:
return a(_that.leaf,_that.box);case DeepB() when b != null:
return b(_that.leaf,_that.box);case DeepC() when c != null:
return c(_that.leaf,_that.box,_that.c);case _:
  return null;

}
}

}

/// @nodoc


class DeepA<T extends Object> implements DeepUnion<T> {
  const DeepA(this.leaf, this.box);
  

@override final  d.Leaf leaf;
@override final  d.Box<T> box;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepACopyWith<T, DeepA<T>> get copyWith => _$DeepACopyWithImpl<T, DeepA<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepA<T>&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.box, box) || other.box == box));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf,box);
}

@override
String toString() {
    return 'DeepUnion<$T>.a(leaf: $leaf, box: $box)';
}


}

/// @nodoc
abstract mixin class $DeepACopyWith<T extends Object,$Res> implements $DeepUnionCopyWith<T, $Res> {
  factory $DeepACopyWith(DeepA<T> value, $Res Function(DeepA<T>) _then) = _$DeepACopyWithImpl;
@override @useResult
$Res call({
 d.Leaf leaf, d.Box<T> box
});


@override $LeafCopyWith<$Res> get leaf;@override $BoxCopyWith<T, $Res> get box;

}
/// @nodoc
class _$DeepACopyWithImpl<T extends Object,$Res>
    implements $DeepACopyWith<T, $Res> {
  _$DeepACopyWithImpl(this._self, this._then);

  final DeepA<T> _self;
  final $Res Function(DeepA<T>) _then;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = null,Object? box = null,}) {
  return _then(DeepA<T>(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf,null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as d.Box<T>,
  ));
}

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<T, $Res> get box {
  
  return $BoxCopyWith<T, $Res>(_self.box, (value) {
    return _then(_self.copyWith(box: value));
  });
}
}

/// @nodoc


class DeepB<T extends Object> implements DeepUnion<T> {
  const DeepB(this.leaf, this.box);
  

@override final  d.Leaf leaf;
@override final  d.Box<T>? box;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepBCopyWith<T, DeepB<T>> get copyWith => _$DeepBCopyWithImpl<T, DeepB<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepB<T>&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.box, box) || other.box == box));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf,box);
}

@override
String toString() {
    return 'DeepUnion<$T>.b(leaf: $leaf, box: $box)';
}


}

/// @nodoc
abstract mixin class $DeepBCopyWith<T extends Object,$Res> implements $DeepUnionCopyWith<T, $Res> {
  factory $DeepBCopyWith(DeepB<T> value, $Res Function(DeepB<T>) _then) = _$DeepBCopyWithImpl;
@override @useResult
$Res call({
 d.Leaf leaf, d.Box<T>? box
});


@override $LeafCopyWith<$Res> get leaf;@override $BoxCopyWith<T, $Res>? get box;

}
/// @nodoc
class _$DeepBCopyWithImpl<T extends Object,$Res>
    implements $DeepBCopyWith<T, $Res> {
  _$DeepBCopyWithImpl(this._self, this._then);

  final DeepB<T> _self;
  final $Res Function(DeepB<T>) _then;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = null,Object? box = freezed,}) {
  return _then(DeepB<T>(
null == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf,freezed == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as d.Box<T>?,
  ));
}

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res> get leaf {
  
  return $LeafCopyWith<$Res>(_self.leaf, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<T, $Res>? get box {
    if (_self.box == null) {
    return null;
  }

  return $BoxCopyWith<T, $Res>(_self.box!, (value) {
    return _then(_self.copyWith(box: value));
  });
}
}

/// @nodoc


class DeepC<T extends Object> implements DeepUnion<T> {
  const DeepC(this.leaf, this.box, this.c);
  

@override final  d.Leaf? leaf;
@override final  d.Box<T> box;
 final  int c;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeepCCopyWith<T, DeepC<T>> get copyWith => _$DeepCCopyWithImpl<T, DeepC<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeepC<T>&&(identical(other.leaf, leaf) || other.leaf == leaf)&&(identical(other.box, box) || other.box == box)&&(identical(other.c, c) || other.c == c));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leaf,box,c);
}

@override
String toString() {
    return 'DeepUnion<$T>.c(leaf: $leaf, box: $box, c: $c)';
}


}

/// @nodoc
abstract mixin class $DeepCCopyWith<T extends Object,$Res> implements $DeepUnionCopyWith<T, $Res> {
  factory $DeepCCopyWith(DeepC<T> value, $Res Function(DeepC<T>) _then) = _$DeepCCopyWithImpl;
@override @useResult
$Res call({
 d.Leaf? leaf, d.Box<T> box, int c
});


@override $LeafCopyWith<$Res>? get leaf;@override $BoxCopyWith<T, $Res> get box;

}
/// @nodoc
class _$DeepCCopyWithImpl<T extends Object,$Res>
    implements $DeepCCopyWith<T, $Res> {
  _$DeepCCopyWithImpl(this._self, this._then);

  final DeepC<T> _self;
  final $Res Function(DeepC<T>) _then;

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaf = freezed,Object? box = null,Object? c = null,}) {
  return _then(DeepC<T>(
freezed == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as d.Leaf?,null == box ? _self.box : box // ignore: cast_nullable_to_non_nullable
as d.Box<T>,null == c ? _self.c : c // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeafCopyWith<$Res>? get leaf {
    if (_self.leaf == null) {
    return null;
  }

  return $LeafCopyWith<$Res>(_self.leaf!, (value) {
    return _then(_self.copyWith(leaf: value));
  });
}/// Create a copy of DeepUnion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BoxCopyWith<T, $Res> get box {
  
  return $BoxCopyWith<T, $Res>(_self.box, (value) {
    return _then(_self.copyWith(box: value));
  });
}
}

// dart format on
