// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sample_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SampleEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SampleEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SampleEvent()';
}


}

/// @nodoc
class $SampleEventCopyWith<$Res>  {
$SampleEventCopyWith(SampleEvent _, $Res Function(SampleEvent) __);
}


/// Adds pattern-matching-related methods to [SampleEvent].
extension SampleEventPatterns on SampleEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _Selected value)?  selected,TResult Function( _Renamed value)?  renamed,TResult Function( Submitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Selected() when selected != null:
return selected(_that);case _Renamed() when renamed != null:
return renamed(_that);case Submitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _Selected value)  selected,required TResult Function( _Renamed value)  renamed,required TResult Function( Submitted value)  submitted,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _Selected():
return selected(_that);case _Renamed():
return renamed(_that);case Submitted():
return submitted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _Selected value)?  selected,TResult? Function( _Renamed value)?  renamed,TResult? Function( Submitted value)?  submitted,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Selected() when selected != null:
return selected(_that);case _Renamed() when renamed != null:
return renamed(_that);case Submitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( Animal animal,  int? index)?  selected,TResult Function( String name,  String alias)?  renamed,TResult Function( Callback onDone,  void Function(int code, {String? reason}) onError,  Transform<String, int>? transform)?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Selected() when selected != null:
return selected(_that.animal,_that.index);case _Renamed() when renamed != null:
return renamed(_that.name,_that.alias);case Submitted() when submitted != null:
return submitted(_that.onDone,_that.onError,_that.transform);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( Animal animal,  int? index)  selected,required TResult Function( String name,  String alias)  renamed,required TResult Function( Callback onDone,  void Function(int code, {String? reason}) onError,  Transform<String, int>? transform)  submitted,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _Selected():
return selected(_that.animal,_that.index);case _Renamed():
return renamed(_that.name,_that.alias);case Submitted():
return submitted(_that.onDone,_that.onError,_that.transform);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( Animal animal,  int? index)?  selected,TResult? Function( String name,  String alias)?  renamed,TResult? Function( Callback onDone,  void Function(int code, {String? reason}) onError,  Transform<String, int>? transform)?  submitted,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Selected() when selected != null:
return selected(_that.animal,_that.index);case _Renamed() when renamed != null:
return renamed(_that.name,_that.alias);case Submitted() when submitted != null:
return submitted(_that.onDone,_that.onError,_that.transform);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SampleEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SampleEvent.started()';
}


}




/// @nodoc


class _Selected implements SampleEvent {
  const _Selected(this.animal, {this.index});
  

 final  Animal animal;
 final  int? index;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectedCopyWith<_Selected> get copyWith => __$SelectedCopyWithImpl<_Selected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Selected&&(identical(other.animal, animal) || other.animal == animal)&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode {
    return Object.hash(runtimeType,animal,index);
}

@override
String toString() {
    return 'SampleEvent.selected(animal: $animal, index: $index)';
}


}

/// @nodoc
abstract mixin class _$SelectedCopyWith<$Res> implements $SampleEventCopyWith<$Res> {
  factory _$SelectedCopyWith(_Selected value, $Res Function(_Selected) _then) = __$SelectedCopyWithImpl;
@useResult
$Res call({
 Animal animal, int? index
});




}
/// @nodoc
class __$SelectedCopyWithImpl<$Res>
    implements _$SelectedCopyWith<$Res> {
  __$SelectedCopyWithImpl(this._self, this._then);

  final _Selected _self;
  final $Res Function(_Selected) _then;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? animal = null,Object? index = freezed,}) {
  return _then(_Selected(
null == animal ? _self.animal : animal // ignore: cast_nullable_to_non_nullable
as Animal,index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _Renamed implements SampleEvent {
  const _Renamed(this.name, [this.alias = 'x']);
  

 final  String name;
@JsonKey() final  String alias;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenamedCopyWith<_Renamed> get copyWith => __$RenamedCopyWithImpl<_Renamed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Renamed&&(identical(other.name, name) || other.name == name)&&(identical(other.alias, alias) || other.alias == alias));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,alias);
}

@override
String toString() {
    return 'SampleEvent.renamed(name: $name, alias: $alias)';
}


}

/// @nodoc
abstract mixin class _$RenamedCopyWith<$Res> implements $SampleEventCopyWith<$Res> {
  factory _$RenamedCopyWith(_Renamed value, $Res Function(_Renamed) _then) = __$RenamedCopyWithImpl;
@useResult
$Res call({
 String name, String alias
});




}
/// @nodoc
class __$RenamedCopyWithImpl<$Res>
    implements _$RenamedCopyWith<$Res> {
  __$RenamedCopyWithImpl(this._self, this._then);

  final _Renamed _self;
  final $Res Function(_Renamed) _then;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? alias = null,}) {
  return _then(_Renamed(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == alias ? _self.alias : alias // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Submitted implements SampleEvent {
  const Submitted({required this.onDone, required this.onError, this.transform});
  

 final  Callback onDone;
 final  void Function(int code, {String? reason}) onError;
 final  Transform<String, int>? transform;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmittedCopyWith<Submitted> get copyWith => _$SubmittedCopyWithImpl<Submitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Submitted&&(identical(other.onDone, onDone) || other.onDone == onDone)&&(identical(other.onError, onError) || other.onError == onError)&&(identical(other.transform, transform) || other.transform == transform));
}


@override
int get hashCode {
    return Object.hash(runtimeType,onDone,onError,transform);
}

@override
String toString() {
    return 'SampleEvent.submitted(onDone: $onDone, onError: $onError, transform: $transform)';
}


}

/// @nodoc
abstract mixin class $SubmittedCopyWith<$Res> implements $SampleEventCopyWith<$Res> {
  factory $SubmittedCopyWith(Submitted value, $Res Function(Submitted) _then) = _$SubmittedCopyWithImpl;
@useResult
$Res call({
 Callback onDone, void Function(int code, {String? reason}) onError, Transform<String, int>? transform
});




}
/// @nodoc
class _$SubmittedCopyWithImpl<$Res>
    implements $SubmittedCopyWith<$Res> {
  _$SubmittedCopyWithImpl(this._self, this._then);

  final Submitted _self;
  final $Res Function(Submitted) _then;

/// Create a copy of SampleEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onDone = null,Object? onError = null,Object? transform = freezed,}) {
  return _then(Submitted(
onDone: null == onDone ? _self.onDone : onDone // ignore: cast_nullable_to_non_nullable
as Callback,onError: null == onError ? _self.onError : onError // ignore: cast_nullable_to_non_nullable
as void Function(int code, {String? reason}),transform: freezed == transform ? _self.transform : transform // ignore: cast_nullable_to_non_nullable
as Transform<String, int>?,
  ));
}


}

/// @nodoc
mixin _$SampleState {

/// Current status.
 Status get status; List<String> get names; List<Animal> get animals; Map<String, List<int>> get table; Set<int> get ids; Duration get delay; String get text; shapes.Shape? get shape; Inner? get inner; dynamic get raw; Object? get any; (int, {String label,})? get record; DateTime? get at;
/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SampleStateCopyWith<SampleState> get copyWith => _$SampleStateCopyWithImpl<SampleState>(this as SampleState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SampleState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SampleState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.names, _this.names)&&const DeepCollectionEquality().equals(other.animals, _this.animals)&&const DeepCollectionEquality().equals(other.table, _this.table)&&const DeepCollectionEquality().equals(other.ids, _this.ids)&&(identical(other.delay, _this.delay) || other.delay == _this.delay)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.shape, _this.shape) || other.shape == _this.shape)&&(identical(other.inner, _this.inner) || other.inner == _this.inner)&&const DeepCollectionEquality().equals(other.raw, _this.raw)&&const DeepCollectionEquality().equals(other.any, _this.any)&&(identical(other.record, _this.record) || other.record == _this.record)&&(identical(other.at, _this.at) || other.at == _this.at));
}


@override
int get hashCode {
  final _this = this as SampleState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.names),const DeepCollectionEquality().hash(_this.animals),const DeepCollectionEquality().hash(_this.table),const DeepCollectionEquality().hash(_this.ids),_this.delay,_this.text,_this.shape,_this.inner,const DeepCollectionEquality().hash(_this.raw),const DeepCollectionEquality().hash(_this.any),_this.record,_this.at);
}

@override
String toString() {
  final _this = this as SampleState;
  return 'SampleState(status: ${_this.status}, names: ${_this.names}, animals: ${_this.animals}, table: ${_this.table}, ids: ${_this.ids}, delay: ${_this.delay}, text: ${_this.text}, shape: ${_this.shape}, inner: ${_this.inner}, raw: ${_this.raw}, any: ${_this.any}, record: ${_this.record}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $SampleStateCopyWith<$Res>  {
  factory $SampleStateCopyWith(SampleState value, $Res Function(SampleState) _then) = _$SampleStateCopyWithImpl;
@useResult
$Res call({
 Status status, List<String> names, List<Animal> animals, Map<String, List<int>> table, Set<int> ids, Duration delay, String text, shapes.Shape? shape, Inner? inner, dynamic raw, Object? any, (int, {String label,})? record, DateTime? at
});


$InnerCopyWith<$Res>? get inner;

}
/// @nodoc
class _$SampleStateCopyWithImpl<$Res>
    implements $SampleStateCopyWith<$Res> {
  _$SampleStateCopyWithImpl(this._self, this._then);

  final SampleState _self;
  final $Res Function(SampleState) _then;

/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? names = null,Object? animals = null,Object? table = null,Object? ids = null,Object? delay = null,Object? text = null,Object? shape = freezed,Object? inner = freezed,Object? raw = freezed,Object? any = freezed,Object? record = freezed,Object? at = freezed,}) {
  return _then(SampleState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,animals: null == animals ? _self.animals : animals // ignore: cast_nullable_to_non_nullable
as List<Animal>,table: null == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as Map<String, List<int>>,ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as Set<int>,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,shape: freezed == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as shapes.Shape?,inner: freezed == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner?,raw: freezed == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as dynamic,any: freezed == any ? _self.any : any ,record: freezed == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as (int, {String label,})?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res>? get inner {
    if (_self.inner == null) {
    return null;
  }

  return $InnerCopyWith<$Res>(_self.inner!, (value) {
    return _then(_self.copyWith(inner: value));
  });
}
}


/// Adds pattern-matching-related methods to [SampleState].
extension SampleStatePatterns on SampleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SampleState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SampleState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SampleState value)  $default,){
final _that = this;
switch (_that) {
case _SampleState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SampleState value)?  $default,){
final _that = this;
switch (_that) {
case _SampleState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Status status,  List<String> names,  List<Animal> animals,  Map<String, List<int>> table,  Set<int> ids,  Duration delay,  String text,  shapes.Shape? shape,  Inner? inner,  dynamic raw,  Object? any,  (int, {String label,})? record,  DateTime? at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SampleState() when $default != null:
return $default(_that.status,_that.names,_that.animals,_that.table,_that.ids,_that.delay,_that.text,_that.shape,_that.inner,_that.raw,_that.any,_that.record,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Status status,  List<String> names,  List<Animal> animals,  Map<String, List<int>> table,  Set<int> ids,  Duration delay,  String text,  shapes.Shape? shape,  Inner? inner,  dynamic raw,  Object? any,  (int, {String label,})? record,  DateTime? at)  $default,) {final _that = this;
switch (_that) {
case _SampleState():
return $default(_that.status,_that.names,_that.animals,_that.table,_that.ids,_that.delay,_that.text,_that.shape,_that.inner,_that.raw,_that.any,_that.record,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Status status,  List<String> names,  List<Animal> animals,  Map<String, List<int>> table,  Set<int> ids,  Duration delay,  String text,  shapes.Shape? shape,  Inner? inner,  dynamic raw,  Object? any,  (int, {String label,})? record,  DateTime? at)?  $default,) {final _that = this;
switch (_that) {
case _SampleState() when $default != null:
return $default(_that.status,_that.names,_that.animals,_that.table,_that.ids,_that.delay,_that.text,_that.shape,_that.inner,_that.raw,_that.any,_that.record,_that.at);case _:
  return null;

}
}

}

/// @nodoc


class _SampleState extends SampleState {
  const _SampleState({this.status = Status.idle,  List<String> names = const <String>[],  List<Animal> animals = const [],  Map<String, List<int>> table = const {},  Set<int> ids = const {}, this.delay = const Duration(seconds: 1), this.text = 'a (b) [c]', this.shape, this.inner, this.raw, this.any, this.record, this.at}): _names = names,_animals = animals,_table = table,_ids = ids,super._();
  

/// Current status.
@override@JsonKey() final  Status status;
 final  List<String> _names;
@override@JsonKey() List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

 final  List<Animal> _animals;
@override@JsonKey() List<Animal> get animals {
  if (_animals is EqualUnmodifiableListView) return _animals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_animals);
}

 final  Map<String, List<int>> _table;
@override@JsonKey() Map<String, List<int>> get table {
  if (_table is EqualUnmodifiableMapView) return _table;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_table);
}

 final  Set<int> _ids;
@override@JsonKey() Set<int> get ids {
  if (_ids is EqualUnmodifiableSetView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ids);
}

@override@JsonKey() final  Duration delay;
@override@JsonKey() final  String text;
@override final  shapes.Shape? shape;
@override final  Inner? inner;
@override final  dynamic raw;
@override final  Object? any;
@override final  (int, {String label,})? record;
@override final  DateTime? at;

/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SampleStateCopyWith<_SampleState> get copyWith => __$SampleStateCopyWithImpl<_SampleState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SampleState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.names, _names)&&const DeepCollectionEquality().equals(other.animals, _animals)&&const DeepCollectionEquality().equals(other.table, _table)&&const DeepCollectionEquality().equals(other.ids, _ids)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.text, text) || other.text == text)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.inner, inner) || other.inner == inner)&&const DeepCollectionEquality().equals(other.raw, raw)&&const DeepCollectionEquality().equals(other.any, any)&&(identical(other.record, record) || other.record == record)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_names),const DeepCollectionEquality().hash(_animals),const DeepCollectionEquality().hash(_table),const DeepCollectionEquality().hash(_ids),delay,text,shape,inner,const DeepCollectionEquality().hash(raw),const DeepCollectionEquality().hash(any),record,at);
}

@override
String toString() {
    return 'SampleState(status: $status, names: $names, animals: $animals, table: $table, ids: $ids, delay: $delay, text: $text, shape: $shape, inner: $inner, raw: $raw, any: $any, record: $record, at: $at)';
}


}

/// @nodoc
abstract mixin class _$SampleStateCopyWith<$Res> implements $SampleStateCopyWith<$Res> {
  factory _$SampleStateCopyWith(_SampleState value, $Res Function(_SampleState) _then) = __$SampleStateCopyWithImpl;
@override @useResult
$Res call({
 Status status, List<String> names, List<Animal> animals, Map<String, List<int>> table, Set<int> ids, Duration delay, String text, shapes.Shape? shape, Inner? inner, dynamic raw, Object? any, (int, {String label,})? record, DateTime? at
});


@override $InnerCopyWith<$Res>? get inner;

}
/// @nodoc
class __$SampleStateCopyWithImpl<$Res>
    implements _$SampleStateCopyWith<$Res> {
  __$SampleStateCopyWithImpl(this._self, this._then);

  final _SampleState _self;
  final $Res Function(_SampleState) _then;

/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? names = null,Object? animals = null,Object? table = null,Object? ids = null,Object? delay = null,Object? text = null,Object? shape = freezed,Object? inner = freezed,Object? raw = freezed,Object? any = freezed,Object? record = freezed,Object? at = freezed,}) {
  return _then(_SampleState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status,names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,animals: null == animals ? _self._animals : animals // ignore: cast_nullable_to_non_nullable
as List<Animal>,table: null == table ? _self._table : table // ignore: cast_nullable_to_non_nullable
as Map<String, List<int>>,ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as Set<int>,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,shape: freezed == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as shapes.Shape?,inner: freezed == inner ? _self.inner : inner // ignore: cast_nullable_to_non_nullable
as Inner?,raw: freezed == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as dynamic,any: freezed == any ? _self.any : any ,record: freezed == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as (int, {String label,})?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SampleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InnerCopyWith<$Res>? get inner {
    if (_self.inner == null) {
    return null;
  }

  return $InnerCopyWith<$Res>(_self.inner!, (value) {
    return _then(_self.copyWith(inner: value));
  });
}
}

/// @nodoc
mixin _$Inner {

 int get id; Leaf? get leaf;
/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InnerCopyWith<Inner> get copyWith => _$InnerCopyWithImpl<Inner>(this as Inner, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Inner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Inner&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.leaf, _this.leaf) || other.leaf == _this.leaf));
}


@override
int get hashCode {
  final _this = this as Inner;
  return Object.hash(runtimeType,_this.id,_this.leaf);
}

@override
String toString() {
  final _this = this as Inner;
  return 'Inner(id: ${_this.id}, leaf: ${_this.leaf})';
}


}

/// @nodoc
abstract mixin class $InnerCopyWith<$Res>  {
  factory $InnerCopyWith(Inner value, $Res Function(Inner) _then) = _$InnerCopyWithImpl;
@useResult
$Res call({
 int id, Leaf? leaf
});


$LeafCopyWith<$Res>? get leaf;

}
/// @nodoc
class _$InnerCopyWithImpl<$Res>
    implements $InnerCopyWith<$Res> {
  _$InnerCopyWithImpl(this._self, this._then);

  final Inner _self;
  final $Res Function(Inner) _then;

/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leaf = freezed,}) {
  return _then(Inner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,leaf: freezed == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf?,
  ));
}
/// Create a copy of Inner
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
}
}


/// Adds pattern-matching-related methods to [Inner].
extension InnerPatterns on Inner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Inner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Inner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Inner value)  $default,){
final _that = this;
switch (_that) {
case _Inner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Inner value)?  $default,){
final _that = this;
switch (_that) {
case _Inner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  Leaf? leaf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Inner() when $default != null:
return $default(_that.id,_that.leaf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  Leaf? leaf)  $default,) {final _that = this;
switch (_that) {
case _Inner():
return $default(_that.id,_that.leaf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  Leaf? leaf)?  $default,) {final _that = this;
switch (_that) {
case _Inner() when $default != null:
return $default(_that.id,_that.leaf);case _:
  return null;

}
}

}

/// @nodoc


class _Inner implements Inner {
   _Inner({required this.id, this.leaf});
  

@override final  int id;
@override final  Leaf? leaf;

/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InnerCopyWith<_Inner> get copyWith => __$InnerCopyWithImpl<_Inner>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Inner&&(identical(other.id, id) || other.id == id)&&(identical(other.leaf, leaf) || other.leaf == leaf));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,leaf);
}

@override
String toString() {
    return 'Inner(id: $id, leaf: $leaf)';
}


}

/// @nodoc
abstract mixin class _$InnerCopyWith<$Res> implements $InnerCopyWith<$Res> {
  factory _$InnerCopyWith(_Inner value, $Res Function(_Inner) _then) = __$InnerCopyWithImpl;
@override @useResult
$Res call({
 int id, Leaf? leaf
});


@override $LeafCopyWith<$Res>? get leaf;

}
/// @nodoc
class __$InnerCopyWithImpl<$Res>
    implements _$InnerCopyWith<$Res> {
  __$InnerCopyWithImpl(this._self, this._then);

  final _Inner _self;
  final $Res Function(_Inner) _then;

/// Create a copy of Inner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leaf = freezed,}) {
  return _then(_Inner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,leaf: freezed == leaf ? _self.leaf : leaf // ignore: cast_nullable_to_non_nullable
as Leaf?,
  ));
}

/// Create a copy of Inner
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
}
}

/// @nodoc
mixin _$Leaf {

 double get value;
/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeafCopyWith<Leaf> get copyWith => _$LeafCopyWithImpl<Leaf>(this as Leaf, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Leaf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Leaf&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as Leaf;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as Leaf;
  return 'Leaf(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $LeafCopyWith<$Res>  {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) _then) = _$LeafCopyWithImpl;
@useResult
$Res call({
 double value
});




}
/// @nodoc
class _$LeafCopyWithImpl<$Res>
    implements $LeafCopyWith<$Res> {
  _$LeafCopyWithImpl(this._self, this._then);

  final Leaf _self;
  final $Res Function(Leaf) _then;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(Leaf(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Leaf].
extension LeafPatterns on Leaf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Leaf value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Leaf() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Leaf value)  $default,){
final _that = this;
switch (_that) {
case _Leaf():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Leaf value)?  $default,){
final _that = this;
switch (_that) {
case _Leaf() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Leaf() when $default != null:
return $default(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value)  $default,) {final _that = this;
switch (_that) {
case _Leaf():
return $default(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value)?  $default,) {final _that = this;
switch (_that) {
case _Leaf() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _Leaf implements Leaf {
  const _Leaf(this.value);
  

@override final  double value;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeafCopyWith<_Leaf> get copyWith => __$LeafCopyWithImpl<_Leaf>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Leaf&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'Leaf(value: $value)';
}


}

/// @nodoc
abstract mixin class _$LeafCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$LeafCopyWith(_Leaf value, $Res Function(_Leaf) _then) = __$LeafCopyWithImpl;
@override @useResult
$Res call({
 double value
});




}
/// @nodoc
class __$LeafCopyWithImpl<$Res>
    implements _$LeafCopyWith<$Res> {
  __$LeafCopyWithImpl(this._self, this._then);

  final _Leaf _self;
  final $Res Function(_Leaf) _then;

/// Create a copy of Leaf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_Leaf(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
