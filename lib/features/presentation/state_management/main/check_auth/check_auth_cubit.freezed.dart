// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_auth_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckAuthState {

 CheckAuthStatus get status;
/// Create a copy of CheckAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckAuthStateCopyWith<CheckAuthState> get copyWith => _$CheckAuthStateCopyWithImpl<CheckAuthState>(this as CheckAuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckAuthState&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'CheckAuthState(status: $status)';
}


}

/// @nodoc
abstract mixin class $CheckAuthStateCopyWith<$Res>  {
  factory $CheckAuthStateCopyWith(CheckAuthState value, $Res Function(CheckAuthState) _then) = _$CheckAuthStateCopyWithImpl;
@useResult
$Res call({
 CheckAuthStatus status
});




}
/// @nodoc
class _$CheckAuthStateCopyWithImpl<$Res>
    implements $CheckAuthStateCopyWith<$Res> {
  _$CheckAuthStateCopyWithImpl(this._self, this._then);

  final CheckAuthState _self;
  final $Res Function(CheckAuthState) _then;

/// Create a copy of CheckAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CheckAuthStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckAuthState].
extension CheckAuthStatePatterns on CheckAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckAuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckAuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckAuthState value)  $default,){
final _that = this;
switch (_that) {
case _CheckAuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckAuthState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckAuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckAuthStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckAuthState() when $default != null:
return $default(_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckAuthStatus status)  $default,) {final _that = this;
switch (_that) {
case _CheckAuthState():
return $default(_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckAuthStatus status)?  $default,) {final _that = this;
switch (_that) {
case _CheckAuthState() when $default != null:
return $default(_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _CheckAuthState implements CheckAuthState {
  const _CheckAuthState({this.status = CheckAuthStatus.initial});
  

@override@JsonKey() final  CheckAuthStatus status;

/// Create a copy of CheckAuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckAuthStateCopyWith<_CheckAuthState> get copyWith => __$CheckAuthStateCopyWithImpl<_CheckAuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckAuthState&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'CheckAuthState(status: $status)';
}


}

/// @nodoc
abstract mixin class _$CheckAuthStateCopyWith<$Res> implements $CheckAuthStateCopyWith<$Res> {
  factory _$CheckAuthStateCopyWith(_CheckAuthState value, $Res Function(_CheckAuthState) _then) = __$CheckAuthStateCopyWithImpl;
@override @useResult
$Res call({
 CheckAuthStatus status
});




}
/// @nodoc
class __$CheckAuthStateCopyWithImpl<$Res>
    implements _$CheckAuthStateCopyWith<$Res> {
  __$CheckAuthStateCopyWithImpl(this._self, this._then);

  final _CheckAuthState _self;
  final $Res Function(_CheckAuthState) _then;

/// Create a copy of CheckAuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_CheckAuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CheckAuthStatus,
  ));
}


}

// dart format on
