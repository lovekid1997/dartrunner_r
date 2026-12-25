// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sample_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SampleEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(Animal animal, int? index) selected,
    required TResult Function(String name, String alias) renamed,
    required TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)
        submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(Animal animal, int? index)? selected,
    TResult? Function(String name, String alias)? renamed,
    TResult? Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(Animal animal, int? index)? selected,
    TResult Function(String name, String alias)? renamed,
    TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Selected value) selected,
    required TResult Function(_Renamed value) renamed,
    required TResult Function(Submitted value) submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Selected value)? selected,
    TResult? Function(_Renamed value)? renamed,
    TResult? Function(Submitted value)? submitted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Selected value)? selected,
    TResult Function(_Renamed value)? renamed,
    TResult Function(Submitted value)? submitted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SampleEventCopyWith<$Res> {
  factory $SampleEventCopyWith(
          SampleEvent value, $Res Function(SampleEvent) then) =
      _$SampleEventCopyWithImpl<$Res, SampleEvent>;
}

/// @nodoc
class _$SampleEventCopyWithImpl<$Res, $Val extends SampleEvent>
    implements $SampleEventCopyWith<$Res> {
  _$SampleEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$SampleEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'SampleEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(Animal animal, int? index) selected,
    required TResult Function(String name, String alias) renamed,
    required TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)
        submitted,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(Animal animal, int? index)? selected,
    TResult? Function(String name, String alias)? renamed,
    TResult? Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(Animal animal, int? index)? selected,
    TResult Function(String name, String alias)? renamed,
    TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Selected value) selected,
    required TResult Function(_Renamed value) renamed,
    required TResult Function(Submitted value) submitted,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Selected value)? selected,
    TResult? Function(_Renamed value)? renamed,
    TResult? Function(Submitted value)? submitted,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Selected value)? selected,
    TResult Function(_Renamed value)? renamed,
    TResult Function(Submitted value)? submitted,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements SampleEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$SelectedImplCopyWith<$Res> {
  factory _$$SelectedImplCopyWith(
          _$SelectedImpl value, $Res Function(_$SelectedImpl) then) =
      __$$SelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Animal animal, int? index});
}

/// @nodoc
class __$$SelectedImplCopyWithImpl<$Res>
    extends _$SampleEventCopyWithImpl<$Res, _$SelectedImpl>
    implements _$$SelectedImplCopyWith<$Res> {
  __$$SelectedImplCopyWithImpl(
      _$SelectedImpl _value, $Res Function(_$SelectedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? animal = null,
    Object? index = freezed,
  }) {
    return _then(_$SelectedImpl(
      null == animal
          ? _value.animal
          : animal // ignore: cast_nullable_to_non_nullable
              as Animal,
      index: freezed == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$SelectedImpl implements _Selected {
  const _$SelectedImpl(this.animal, {this.index});

  @override
  final Animal animal;
  @override
  final int? index;

  @override
  String toString() {
    return 'SampleEvent.selected(animal: $animal, index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectedImpl &&
            (identical(other.animal, animal) || other.animal == animal) &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, animal, index);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectedImplCopyWith<_$SelectedImpl> get copyWith =>
      __$$SelectedImplCopyWithImpl<_$SelectedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(Animal animal, int? index) selected,
    required TResult Function(String name, String alias) renamed,
    required TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)
        submitted,
  }) {
    return selected(animal, index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(Animal animal, int? index)? selected,
    TResult? Function(String name, String alias)? renamed,
    TResult? Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
  }) {
    return selected?.call(animal, index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(Animal animal, int? index)? selected,
    TResult Function(String name, String alias)? renamed,
    TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
    required TResult orElse(),
  }) {
    if (selected != null) {
      return selected(animal, index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Selected value) selected,
    required TResult Function(_Renamed value) renamed,
    required TResult Function(Submitted value) submitted,
  }) {
    return selected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Selected value)? selected,
    TResult? Function(_Renamed value)? renamed,
    TResult? Function(Submitted value)? submitted,
  }) {
    return selected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Selected value)? selected,
    TResult Function(_Renamed value)? renamed,
    TResult Function(Submitted value)? submitted,
    required TResult orElse(),
  }) {
    if (selected != null) {
      return selected(this);
    }
    return orElse();
  }
}

abstract class _Selected implements SampleEvent {
  const factory _Selected(final Animal animal, {final int? index}) =
      _$SelectedImpl;

  Animal get animal;
  int? get index;
  @JsonKey(ignore: true)
  _$$SelectedImplCopyWith<_$SelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RenamedImplCopyWith<$Res> {
  factory _$$RenamedImplCopyWith(
          _$RenamedImpl value, $Res Function(_$RenamedImpl) then) =
      __$$RenamedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, String alias});
}

/// @nodoc
class __$$RenamedImplCopyWithImpl<$Res>
    extends _$SampleEventCopyWithImpl<$Res, _$RenamedImpl>
    implements _$$RenamedImplCopyWith<$Res> {
  __$$RenamedImplCopyWithImpl(
      _$RenamedImpl _value, $Res Function(_$RenamedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? alias = null,
  }) {
    return _then(_$RenamedImpl(
      null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      null == alias
          ? _value.alias
          : alias // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$RenamedImpl implements _Renamed {
  const _$RenamedImpl(this.name, [this.alias = 'x']);

  @override
  final String name;
  @override
  @JsonKey()
  final String alias;

  @override
  String toString() {
    return 'SampleEvent.renamed(name: $name, alias: $alias)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RenamedImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.alias, alias) || other.alias == alias));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, alias);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RenamedImplCopyWith<_$RenamedImpl> get copyWith =>
      __$$RenamedImplCopyWithImpl<_$RenamedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(Animal animal, int? index) selected,
    required TResult Function(String name, String alias) renamed,
    required TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)
        submitted,
  }) {
    return renamed(name, alias);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(Animal animal, int? index)? selected,
    TResult? Function(String name, String alias)? renamed,
    TResult? Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
  }) {
    return renamed?.call(name, alias);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(Animal animal, int? index)? selected,
    TResult Function(String name, String alias)? renamed,
    TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
    required TResult orElse(),
  }) {
    if (renamed != null) {
      return renamed(name, alias);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Selected value) selected,
    required TResult Function(_Renamed value) renamed,
    required TResult Function(Submitted value) submitted,
  }) {
    return renamed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Selected value)? selected,
    TResult? Function(_Renamed value)? renamed,
    TResult? Function(Submitted value)? submitted,
  }) {
    return renamed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Selected value)? selected,
    TResult Function(_Renamed value)? renamed,
    TResult Function(Submitted value)? submitted,
    required TResult orElse(),
  }) {
    if (renamed != null) {
      return renamed(this);
    }
    return orElse();
  }
}

abstract class _Renamed implements SampleEvent {
  const factory _Renamed(final String name, [final String alias]) =
      _$RenamedImpl;

  String get name;
  String get alias;
  @JsonKey(ignore: true)
  _$$RenamedImplCopyWith<_$RenamedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SubmittedImplCopyWith<$Res> {
  factory _$$SubmittedImplCopyWith(
          _$SubmittedImpl value, $Res Function(_$SubmittedImpl) then) =
      __$$SubmittedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {Callback onDone,
      void Function(int, {String? reason}) onError,
      Transform<String, int>? transform});
}

/// @nodoc
class __$$SubmittedImplCopyWithImpl<$Res>
    extends _$SampleEventCopyWithImpl<$Res, _$SubmittedImpl>
    implements _$$SubmittedImplCopyWith<$Res> {
  __$$SubmittedImplCopyWithImpl(
      _$SubmittedImpl _value, $Res Function(_$SubmittedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? onDone = null,
    Object? onError = null,
    Object? transform = freezed,
  }) {
    return _then(_$SubmittedImpl(
      onDone: null == onDone
          ? _value.onDone
          : onDone // ignore: cast_nullable_to_non_nullable
              as Callback,
      onError: null == onError
          ? _value.onError
          : onError // ignore: cast_nullable_to_non_nullable
              as void Function(int, {String? reason}),
      transform: freezed == transform
          ? _value.transform
          : transform // ignore: cast_nullable_to_non_nullable
              as Transform<String, int>?,
    ));
  }
}

/// @nodoc

class _$SubmittedImpl implements Submitted {
  const _$SubmittedImpl(
      {required this.onDone, required this.onError, this.transform});

  @override
  final Callback onDone;
  @override
  final void Function(int, {String? reason}) onError;
  @override
  final Transform<String, int>? transform;

  @override
  String toString() {
    return 'SampleEvent.submitted(onDone: $onDone, onError: $onError, transform: $transform)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmittedImpl &&
            (identical(other.onDone, onDone) || other.onDone == onDone) &&
            (identical(other.onError, onError) || other.onError == onError) &&
            (identical(other.transform, transform) ||
                other.transform == transform));
  }

  @override
  int get hashCode => Object.hash(runtimeType, onDone, onError, transform);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmittedImplCopyWith<_$SubmittedImpl> get copyWith =>
      __$$SubmittedImplCopyWithImpl<_$SubmittedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(Animal animal, int? index) selected,
    required TResult Function(String name, String alias) renamed,
    required TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)
        submitted,
  }) {
    return submitted(onDone, onError, transform);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(Animal animal, int? index)? selected,
    TResult? Function(String name, String alias)? renamed,
    TResult? Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
  }) {
    return submitted?.call(onDone, onError, transform);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(Animal animal, int? index)? selected,
    TResult Function(String name, String alias)? renamed,
    TResult Function(
            Callback onDone,
            void Function(int, {String? reason}) onError,
            Transform<String, int>? transform)?
        submitted,
    required TResult orElse(),
  }) {
    if (submitted != null) {
      return submitted(onDone, onError, transform);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Selected value) selected,
    required TResult Function(_Renamed value) renamed,
    required TResult Function(Submitted value) submitted,
  }) {
    return submitted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Selected value)? selected,
    TResult? Function(_Renamed value)? renamed,
    TResult? Function(Submitted value)? submitted,
  }) {
    return submitted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Selected value)? selected,
    TResult Function(_Renamed value)? renamed,
    TResult Function(Submitted value)? submitted,
    required TResult orElse(),
  }) {
    if (submitted != null) {
      return submitted(this);
    }
    return orElse();
  }
}

abstract class Submitted implements SampleEvent {
  const factory Submitted(
      {required final Callback onDone,
      required final void Function(int, {String? reason}) onError,
      final Transform<String, int>? transform}) = _$SubmittedImpl;

  Callback get onDone;
  void Function(int, {String? reason}) get onError;
  Transform<String, int>? get transform;
  @JsonKey(ignore: true)
  _$$SubmittedImplCopyWith<_$SubmittedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SampleState {
  /// Current status.
  Status get status => throw _privateConstructorUsedError;
  List<String> get names => throw _privateConstructorUsedError;
  List<Animal> get animals => throw _privateConstructorUsedError;
  Map<String, List<int>> get table => throw _privateConstructorUsedError;
  Set<int> get ids => throw _privateConstructorUsedError;
  Duration get delay => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  shapes.Shape? get shape => throw _privateConstructorUsedError;
  Inner? get inner => throw _privateConstructorUsedError;
  dynamic get raw => throw _privateConstructorUsedError;
  Object? get any => throw _privateConstructorUsedError;
  (int, {String label})? get record => throw _privateConstructorUsedError;
  DateTime? get at => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SampleStateCopyWith<SampleState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SampleStateCopyWith<$Res> {
  factory $SampleStateCopyWith(
          SampleState value, $Res Function(SampleState) then) =
      _$SampleStateCopyWithImpl<$Res, SampleState>;
  @useResult
  $Res call(
      {Status status,
      List<String> names,
      List<Animal> animals,
      Map<String, List<int>> table,
      Set<int> ids,
      Duration delay,
      String text,
      shapes.Shape? shape,
      Inner? inner,
      dynamic raw,
      Object? any,
      (int, {String label})? record,
      DateTime? at});

  $InnerCopyWith<$Res>? get inner;
}

/// @nodoc
class _$SampleStateCopyWithImpl<$Res, $Val extends SampleState>
    implements $SampleStateCopyWith<$Res> {
  _$SampleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? names = null,
    Object? animals = null,
    Object? table = null,
    Object? ids = null,
    Object? delay = null,
    Object? text = null,
    Object? shape = freezed,
    Object? inner = freezed,
    Object? raw = freezed,
    Object? any = freezed,
    Object? record = freezed,
    Object? at = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      names: null == names
          ? _value.names
          : names // ignore: cast_nullable_to_non_nullable
              as List<String>,
      animals: null == animals
          ? _value.animals
          : animals // ignore: cast_nullable_to_non_nullable
              as List<Animal>,
      table: null == table
          ? _value.table
          : table // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      ids: null == ids
          ? _value.ids
          : ids // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      delay: null == delay
          ? _value.delay
          : delay // ignore: cast_nullable_to_non_nullable
              as Duration,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as shapes.Shape?,
      inner: freezed == inner
          ? _value.inner
          : inner // ignore: cast_nullable_to_non_nullable
              as Inner?,
      raw: freezed == raw
          ? _value.raw
          : raw // ignore: cast_nullable_to_non_nullable
              as dynamic,
      any: freezed == any ? _value.any : any,
      record: freezed == record
          ? _value.record
          : record // ignore: cast_nullable_to_non_nullable
              as (int, {String label})?,
      at: freezed == at
          ? _value.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $InnerCopyWith<$Res>? get inner {
    if (_value.inner == null) {
      return null;
    }

    return $InnerCopyWith<$Res>(_value.inner!, (value) {
      return _then(_value.copyWith(inner: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SampleStateImplCopyWith<$Res>
    implements $SampleStateCopyWith<$Res> {
  factory _$$SampleStateImplCopyWith(
          _$SampleStateImpl value, $Res Function(_$SampleStateImpl) then) =
      __$$SampleStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Status status,
      List<String> names,
      List<Animal> animals,
      Map<String, List<int>> table,
      Set<int> ids,
      Duration delay,
      String text,
      shapes.Shape? shape,
      Inner? inner,
      dynamic raw,
      Object? any,
      (int, {String label})? record,
      DateTime? at});

  @override
  $InnerCopyWith<$Res>? get inner;
}

/// @nodoc
class __$$SampleStateImplCopyWithImpl<$Res>
    extends _$SampleStateCopyWithImpl<$Res, _$SampleStateImpl>
    implements _$$SampleStateImplCopyWith<$Res> {
  __$$SampleStateImplCopyWithImpl(
      _$SampleStateImpl _value, $Res Function(_$SampleStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? names = null,
    Object? animals = null,
    Object? table = null,
    Object? ids = null,
    Object? delay = null,
    Object? text = null,
    Object? shape = freezed,
    Object? inner = freezed,
    Object? raw = freezed,
    Object? any = freezed,
    Object? record = freezed,
    Object? at = freezed,
  }) {
    return _then(_$SampleStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      names: null == names
          ? _value._names
          : names // ignore: cast_nullable_to_non_nullable
              as List<String>,
      animals: null == animals
          ? _value._animals
          : animals // ignore: cast_nullable_to_non_nullable
              as List<Animal>,
      table: null == table
          ? _value._table
          : table // ignore: cast_nullable_to_non_nullable
              as Map<String, List<int>>,
      ids: null == ids
          ? _value._ids
          : ids // ignore: cast_nullable_to_non_nullable
              as Set<int>,
      delay: null == delay
          ? _value.delay
          : delay // ignore: cast_nullable_to_non_nullable
              as Duration,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as shapes.Shape?,
      inner: freezed == inner
          ? _value.inner
          : inner // ignore: cast_nullable_to_non_nullable
              as Inner?,
      raw: freezed == raw
          ? _value.raw
          : raw // ignore: cast_nullable_to_non_nullable
              as dynamic,
      any: freezed == any ? _value.any : any,
      record: freezed == record
          ? _value.record
          : record // ignore: cast_nullable_to_non_nullable
              as (int, {String label})?,
      at: freezed == at
          ? _value.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class _$SampleStateImpl extends _SampleState {
  const _$SampleStateImpl(
      {this.status = Status.idle,
      final List<String> names = const <String>[],
      final List<Animal> animals = const [],
      final Map<String, List<int>> table = const {},
      final Set<int> ids = const {},
      this.delay = const Duration(seconds: 1),
      this.text = 'a (b) [c]',
      this.shape,
      this.inner,
      this.raw,
      this.any,
      this.record,
      this.at})
      : _names = names,
        _animals = animals,
        _table = table,
        _ids = ids,
        super._();

  /// Current status.
  @override
  @JsonKey()
  final Status status;
  final List<String> _names;
  @override
  @JsonKey()
  List<String> get names {
    if (_names is EqualUnmodifiableListView) return _names;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_names);
  }

  final List<Animal> _animals;
  @override
  @JsonKey()
  List<Animal> get animals {
    if (_animals is EqualUnmodifiableListView) return _animals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_animals);
  }

  final Map<String, List<int>> _table;
  @override
  @JsonKey()
  Map<String, List<int>> get table {
    if (_table is EqualUnmodifiableMapView) return _table;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_table);
  }

  final Set<int> _ids;
  @override
  @JsonKey()
  Set<int> get ids {
    if (_ids is EqualUnmodifiableSetView) return _ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_ids);
  }

  @override
  @JsonKey()
  final Duration delay;
  @override
  @JsonKey()
  final String text;
  @override
  final shapes.Shape? shape;
  @override
  final Inner? inner;
  @override
  final dynamic raw;
  @override
  final Object? any;
  @override
  final (int, {String label})? record;
  @override
  final DateTime? at;

  @override
  String toString() {
    return 'SampleState(status: $status, names: $names, animals: $animals, table: $table, ids: $ids, delay: $delay, text: $text, shape: $shape, inner: $inner, raw: $raw, any: $any, record: $record, at: $at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SampleStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._names, _names) &&
            const DeepCollectionEquality().equals(other._animals, _animals) &&
            const DeepCollectionEquality().equals(other._table, _table) &&
            const DeepCollectionEquality().equals(other._ids, _ids) &&
            (identical(other.delay, delay) || other.delay == delay) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            (identical(other.inner, inner) || other.inner == inner) &&
            const DeepCollectionEquality().equals(other.raw, raw) &&
            const DeepCollectionEquality().equals(other.any, any) &&
            (identical(other.record, record) || other.record == record) &&
            (identical(other.at, at) || other.at == at));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_names),
      const DeepCollectionEquality().hash(_animals),
      const DeepCollectionEquality().hash(_table),
      const DeepCollectionEquality().hash(_ids),
      delay,
      text,
      shape,
      inner,
      const DeepCollectionEquality().hash(raw),
      const DeepCollectionEquality().hash(any),
      record,
      at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SampleStateImplCopyWith<_$SampleStateImpl> get copyWith =>
      __$$SampleStateImplCopyWithImpl<_$SampleStateImpl>(this, _$identity);
}

abstract class _SampleState extends SampleState {
  const factory _SampleState(
      {final Status status,
      final List<String> names,
      final List<Animal> animals,
      final Map<String, List<int>> table,
      final Set<int> ids,
      final Duration delay,
      final String text,
      final shapes.Shape? shape,
      final Inner? inner,
      final dynamic raw,
      final Object? any,
      final (int, {String label})? record,
      final DateTime? at}) = _$SampleStateImpl;
  const _SampleState._() : super._();

  @override

  /// Current status.
  Status get status;
  @override
  List<String> get names;
  @override
  List<Animal> get animals;
  @override
  Map<String, List<int>> get table;
  @override
  Set<int> get ids;
  @override
  Duration get delay;
  @override
  String get text;
  @override
  shapes.Shape? get shape;
  @override
  Inner? get inner;
  @override
  dynamic get raw;
  @override
  Object? get any;
  @override
  (int, {String label})? get record;
  @override
  DateTime? get at;
  @override
  @JsonKey(ignore: true)
  _$$SampleStateImplCopyWith<_$SampleStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Inner {
  int get id => throw _privateConstructorUsedError;
  Leaf? get leaf => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $InnerCopyWith<Inner> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InnerCopyWith<$Res> {
  factory $InnerCopyWith(Inner value, $Res Function(Inner) then) =
      _$InnerCopyWithImpl<$Res, Inner>;
  @useResult
  $Res call({int id, Leaf? leaf});

  $LeafCopyWith<$Res>? get leaf;
}

/// @nodoc
class _$InnerCopyWithImpl<$Res, $Val extends Inner>
    implements $InnerCopyWith<$Res> {
  _$InnerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaf = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      leaf: freezed == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as Leaf?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeafCopyWith<$Res>? get leaf {
    if (_value.leaf == null) {
      return null;
    }

    return $LeafCopyWith<$Res>(_value.leaf!, (value) {
      return _then(_value.copyWith(leaf: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InnerImplCopyWith<$Res> implements $InnerCopyWith<$Res> {
  factory _$$InnerImplCopyWith(
          _$InnerImpl value, $Res Function(_$InnerImpl) then) =
      __$$InnerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, Leaf? leaf});

  @override
  $LeafCopyWith<$Res>? get leaf;
}

/// @nodoc
class __$$InnerImplCopyWithImpl<$Res>
    extends _$InnerCopyWithImpl<$Res, _$InnerImpl>
    implements _$$InnerImplCopyWith<$Res> {
  __$$InnerImplCopyWithImpl(
      _$InnerImpl _value, $Res Function(_$InnerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaf = freezed,
  }) {
    return _then(_$InnerImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      leaf: freezed == leaf
          ? _value.leaf
          : leaf // ignore: cast_nullable_to_non_nullable
              as Leaf?,
    ));
  }
}

/// @nodoc

class _$InnerImpl implements _Inner {
  _$InnerImpl({required this.id, this.leaf});

  @override
  final int id;
  @override
  final Leaf? leaf;

  @override
  String toString() {
    return 'Inner(id: $id, leaf: $leaf)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InnerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.leaf, leaf) || other.leaf == leaf));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, leaf);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InnerImplCopyWith<_$InnerImpl> get copyWith =>
      __$$InnerImplCopyWithImpl<_$InnerImpl>(this, _$identity);
}

abstract class _Inner implements Inner {
  factory _Inner({required final int id, final Leaf? leaf}) = _$InnerImpl;

  @override
  int get id;
  @override
  Leaf? get leaf;
  @override
  @JsonKey(ignore: true)
  _$$InnerImplCopyWith<_$InnerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Leaf {
  double get value => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LeafCopyWith<Leaf> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeafCopyWith<$Res> {
  factory $LeafCopyWith(Leaf value, $Res Function(Leaf) then) =
      _$LeafCopyWithImpl<$Res, Leaf>;
  @useResult
  $Res call({double value});
}

/// @nodoc
class _$LeafCopyWithImpl<$Res, $Val extends Leaf>
    implements $LeafCopyWith<$Res> {
  _$LeafCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeafImplCopyWith<$Res> implements $LeafCopyWith<$Res> {
  factory _$$LeafImplCopyWith(
          _$LeafImpl value, $Res Function(_$LeafImpl) then) =
      __$$LeafImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double value});
}

/// @nodoc
class __$$LeafImplCopyWithImpl<$Res>
    extends _$LeafCopyWithImpl<$Res, _$LeafImpl>
    implements _$$LeafImplCopyWith<$Res> {
  __$$LeafImplCopyWithImpl(_$LeafImpl _value, $Res Function(_$LeafImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$LeafImpl(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$LeafImpl implements _Leaf {
  const _$LeafImpl(this.value);

  @override
  final double value;

  @override
  String toString() {
    return 'Leaf(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeafImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeafImplCopyWith<_$LeafImpl> get copyWith =>
      __$$LeafImplCopyWithImpl<_$LeafImpl>(this, _$identity);
}

abstract class _Leaf implements Leaf {
  const factory _Leaf(final double value) = _$LeafImpl;

  @override
  double get value;
  @override
  @JsonKey(ignore: true)
  _$$LeafImplCopyWith<_$LeafImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
