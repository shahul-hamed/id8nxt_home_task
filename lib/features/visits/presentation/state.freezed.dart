// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActionEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActionEvent()';
}


}

/// @nodoc
class $ActionEventCopyWith<$Res>  {
$ActionEventCopyWith(ActionEvent _, $Res Function(ActionEvent) __);
}


/// Adds pattern-matching-related methods to [ActionEvent].
extension ActionEventPatterns on ActionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Load value)?  load,TResult Function( Pick value)?  pick,TResult Function( Remove value)?  remove,TResult Function( Submit value)?  submit,TResult Function( Sync value)?  sync,TResult Function( Network value)?  network,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Load() when load != null:
return load(_that);case Pick() when pick != null:
return pick(_that);case Remove() when remove != null:
return remove(_that);case Submit() when submit != null:
return submit(_that);case Sync() when sync != null:
return sync(_that);case Network() when network != null:
return network(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Load value)  load,required TResult Function( Pick value)  pick,required TResult Function( Remove value)  remove,required TResult Function( Submit value)  submit,required TResult Function( Sync value)  sync,required TResult Function( Network value)  network,}){
final _that = this;
switch (_that) {
case Load():
return load(_that);case Pick():
return pick(_that);case Remove():
return remove(_that);case Submit():
return submit(_that);case Sync():
return sync(_that);case Network():
return network(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Load value)?  load,TResult? Function( Pick value)?  pick,TResult? Function( Remove value)?  remove,TResult? Function( Submit value)?  submit,TResult? Function( Sync value)?  sync,TResult? Function( Network value)?  network,}){
final _that = this;
switch (_that) {
case Load() when load != null:
return load(_that);case Pick() when pick != null:
return pick(_that);case Remove() when remove != null:
return remove(_that);case Submit() when submit != null:
return submit(_that);case Sync() when sync != null:
return sync(_that);case Network() when network != null:
return network(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( bool camera)?  pick,TResult Function()?  remove,TResult Function( String shop,  Outcome outcome,  String note)?  submit,TResult Function( String? id,  bool manual)?  sync,TResult Function( bool online)?  network,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Load() when load != null:
return load();case Pick() when pick != null:
return pick(_that.camera);case Remove() when remove != null:
return remove();case Submit() when submit != null:
return submit(_that.shop,_that.outcome,_that.note);case Sync() when sync != null:
return sync(_that.id,_that.manual);case Network() when network != null:
return network(_that.online);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( bool camera)  pick,required TResult Function()  remove,required TResult Function( String shop,  Outcome outcome,  String note)  submit,required TResult Function( String? id,  bool manual)  sync,required TResult Function( bool online)  network,}) {final _that = this;
switch (_that) {
case Load():
return load();case Pick():
return pick(_that.camera);case Remove():
return remove();case Submit():
return submit(_that.shop,_that.outcome,_that.note);case Sync():
return sync(_that.id,_that.manual);case Network():
return network(_that.online);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( bool camera)?  pick,TResult? Function()?  remove,TResult? Function( String shop,  Outcome outcome,  String note)?  submit,TResult? Function( String? id,  bool manual)?  sync,TResult? Function( bool online)?  network,}) {final _that = this;
switch (_that) {
case Load() when load != null:
return load();case Pick() when pick != null:
return pick(_that.camera);case Remove() when remove != null:
return remove();case Submit() when submit != null:
return submit(_that.shop,_that.outcome,_that.note);case Sync() when sync != null:
return sync(_that.id,_that.manual);case Network() when network != null:
return network(_that.online);case _:
  return null;

}
}

}

/// @nodoc


class Load implements ActionEvent {
  const Load();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Load);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActionEvent.load()';
}


}




/// @nodoc


class Pick implements ActionEvent {
  const Pick(this.camera);


 final  bool camera;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickCopyWith<Pick> get copyWith => _$PickCopyWithImpl<Pick>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pick&&(identical(other.camera, camera) || other.camera == camera));
}


@override
int get hashCode => Object.hash(runtimeType,camera);

@override
String toString() {
  return 'ActionEvent.pick(camera: $camera)';
}


}

/// @nodoc
abstract mixin class $PickCopyWith<$Res> implements $ActionEventCopyWith<$Res> {
  factory $PickCopyWith(Pick value, $Res Function(Pick) _then) = _$PickCopyWithImpl;
@useResult
$Res call({
 bool camera
});




}
/// @nodoc
class _$PickCopyWithImpl<$Res>
    implements $PickCopyWith<$Res> {
  _$PickCopyWithImpl(this._self, this._then);

  final Pick _self;
  final $Res Function(Pick) _then;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? camera = null,}) {
  return _then(Pick(
null == camera ? _self.camera : camera // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Remove implements ActionEvent {
  const Remove();







@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Remove);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActionEvent.remove()';
}


}




/// @nodoc


class Submit implements ActionEvent {
  const Submit(this.shop, this.outcome, this.note);


 final  String shop;
 final  Outcome outcome;
 final  String note;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitCopyWith<Submit> get copyWith => _$SubmitCopyWithImpl<Submit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Submit&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,shop,outcome,note);

@override
String toString() {
  return 'ActionEvent.submit(shop: $shop, outcome: $outcome, note: $note)';
}


}

/// @nodoc
abstract mixin class $SubmitCopyWith<$Res> implements $ActionEventCopyWith<$Res> {
  factory $SubmitCopyWith(Submit value, $Res Function(Submit) _then) = _$SubmitCopyWithImpl;
@useResult
$Res call({
 String shop, Outcome outcome, String note
});




}
/// @nodoc
class _$SubmitCopyWithImpl<$Res>
    implements $SubmitCopyWith<$Res> {
  _$SubmitCopyWithImpl(this._self, this._then);

  final Submit _self;
  final $Res Function(Submit) _then;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shop = null,Object? outcome = null,Object? note = null,}) {
  return _then(Submit(
null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as String,null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as Outcome,null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Sync implements ActionEvent {
  const Sync({this.id, this.manual = false});


 final  String? id;
@JsonKey() final  bool manual;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncCopyWith<Sync> get copyWith => _$SyncCopyWithImpl<Sync>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sync&&(identical(other.id, id) || other.id == id)&&(identical(other.manual, manual) || other.manual == manual));
}


@override
int get hashCode => Object.hash(runtimeType,id,manual);

@override
String toString() {
  return 'ActionEvent.sync(id: $id, manual: $manual)';
}


}

/// @nodoc
abstract mixin class $SyncCopyWith<$Res> implements $ActionEventCopyWith<$Res> {
  factory $SyncCopyWith(Sync value, $Res Function(Sync) _then) = _$SyncCopyWithImpl;
@useResult
$Res call({
 String? id, bool manual
});




}
/// @nodoc
class _$SyncCopyWithImpl<$Res>
    implements $SyncCopyWith<$Res> {
  _$SyncCopyWithImpl(this._self, this._then);

  final Sync _self;
  final $Res Function(Sync) _then;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? manual = null,}) {
  return _then(Sync(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,manual: null == manual ? _self.manual : manual // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Network implements ActionEvent {
  const Network(this.online);


 final  bool online;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkCopyWith<Network> get copyWith => _$NetworkCopyWithImpl<Network>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Network&&(identical(other.online, online) || other.online == online));
}


@override
int get hashCode => Object.hash(runtimeType,online);

@override
String toString() {
  return 'ActionEvent.network(online: $online)';
}


}

/// @nodoc
abstract mixin class $NetworkCopyWith<$Res> implements $ActionEventCopyWith<$Res> {
  factory $NetworkCopyWith(Network value, $Res Function(Network) _then) = _$NetworkCopyWithImpl;
@useResult
$Res call({
 bool online
});




}
/// @nodoc
class _$NetworkCopyWithImpl<$Res>
    implements $NetworkCopyWith<$Res> {
  _$NetworkCopyWithImpl(this._self, this._then);

  final Network _self;
  final $Res Function(Network) _then;

/// Create a copy of ActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? online = null,}) {
  return _then(Network(
null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ViewState {

 List<Entry>? get entries; Photos? get photos; bool get busy; bool get saved; bool get online; String? get error;
/// Create a copy of ViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ViewStateCopyWith<ViewState> get copyWith => _$ViewStateCopyWithImpl<ViewState>(this as ViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewState&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.photos, photos) || other.photos == photos)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.online, online) || other.online == online)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),photos,busy,saved,online,error);

@override
String toString() {
  return 'ViewState(entries: $entries, photos: $photos, busy: $busy, saved: $saved, online: $online, error: $error)';
}


}

/// @nodoc
abstract mixin class $ViewStateCopyWith<$Res>  {
  factory $ViewStateCopyWith(ViewState value, $Res Function(ViewState) _then) = _$ViewStateCopyWithImpl;
@useResult
$Res call({
 List<Entry>? entries, Photos? photos, bool busy, bool saved, bool online, String? error
});




}
/// @nodoc
class _$ViewStateCopyWithImpl<$Res>
    implements $ViewStateCopyWith<$Res> {
  _$ViewStateCopyWithImpl(this._self, this._then);

  final ViewState _self;
  final $Res Function(ViewState) _then;

/// Create a copy of ViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = freezed,Object? photos = freezed,Object? busy = null,Object? saved = null,Object? online = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
entries: freezed == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<Entry>?,photos: freezed == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as Photos?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ViewState].
extension ViewStatePatterns on ViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ViewState value)  $default,){
final _that = this;
switch (_that) {
case _ViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Entry>? entries,  Photos? photos,  bool busy,  bool saved,  bool online,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ViewState() when $default != null:
return $default(_that.entries,_that.photos,_that.busy,_that.saved,_that.online,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Entry>? entries,  Photos? photos,  bool busy,  bool saved,  bool online,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ViewState():
return $default(_that.entries,_that.photos,_that.busy,_that.saved,_that.online,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Entry>? entries,  Photos? photos,  bool busy,  bool saved,  bool online,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ViewState() when $default != null:
return $default(_that.entries,_that.photos,_that.busy,_that.saved,_that.online,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ViewState implements ViewState {
  const _ViewState({final  List<Entry>? entries, this.photos, this.busy = false, this.saved = false, this.online = true, this.error}): _entries = entries;


 final  List<Entry>? _entries;
@override List<Entry>? get entries {
  final value = _entries;
  if (value == null) return null;
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  Photos? photos;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool saved;
@override@JsonKey() final  bool online;
@override final  String? error;

/// Create a copy of ViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewStateCopyWith<_ViewState> get copyWith => __$ViewStateCopyWithImpl<_ViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ViewState&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.photos, photos) || other.photos == photos)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.online, online) || other.online == online)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),photos,busy,saved,online,error);

@override
String toString() {
  return 'ViewState(entries: $entries, photos: $photos, busy: $busy, saved: $saved, online: $online, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ViewStateCopyWith<$Res> implements $ViewStateCopyWith<$Res> {
  factory _$ViewStateCopyWith(_ViewState value, $Res Function(_ViewState) _then) = __$ViewStateCopyWithImpl;
@override @useResult
$Res call({
 List<Entry>? entries, Photos? photos, bool busy, bool saved, bool online, String? error
});




}
/// @nodoc
class __$ViewStateCopyWithImpl<$Res>
    implements _$ViewStateCopyWith<$Res> {
  __$ViewStateCopyWithImpl(this._self, this._then);

  final _ViewState _self;
  final $Res Function(_ViewState) _then;

/// Create a copy of ViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = freezed,Object? photos = freezed,Object? busy = null,Object? saved = null,Object? online = null,Object? error = freezed,}) {
  return _then(_ViewState(
entries: freezed == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<Entry>?,photos: freezed == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as Photos?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
