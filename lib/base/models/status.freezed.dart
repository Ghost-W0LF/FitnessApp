// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Status<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Status<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Status<$T>()';
}


}

/// @nodoc
class $StatusCopyWith<T,$Res>  {
$StatusCopyWith(Status<T> _, $Res Function(Status<T>) __);
}


/// Adds pattern-matching-related methods to [Status].
extension StatusPatterns<T> on Status<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Idle<T> value)?  idle,TResult Function( Loading<T> value)?  loading,TResult Function( SuccessView<T> value)?  success,TResult Function( FailureView<T> value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle(_that);case Loading() when loading != null:
return loading(_that);case SuccessView() when success != null:
return success(_that);case FailureView() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Idle<T> value)  idle,required TResult Function( Loading<T> value)  loading,required TResult Function( SuccessView<T> value)  success,required TResult Function( FailureView<T> value)  failure,}){
final _that = this;
switch (_that) {
case Idle():
return idle(_that);case Loading():
return loading(_that);case SuccessView():
return success(_that);case FailureView():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Idle<T> value)?  idle,TResult? Function( Loading<T> value)?  loading,TResult? Function( SuccessView<T> value)?  success,TResult? Function( FailureView<T> value)?  failure,}){
final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle(_that);case Loading() when loading != null:
return loading(_that);case SuccessView() when success != null:
return success(_that);case FailureView() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( String reason)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle();case Loading() when loading != null:
return loading();case SuccessView() when success != null:
return success(_that.data);case FailureView() when failure != null:
return failure(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( String reason)  failure,}) {final _that = this;
switch (_that) {
case Idle():
return idle();case Loading():
return loading();case SuccessView():
return success(_that.data);case FailureView():
return failure(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( String reason)?  failure,}) {final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle();case Loading() when loading != null:
return loading();case SuccessView() when success != null:
return success(_that.data);case FailureView() when failure != null:
return failure(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class Idle<T> implements Status<T> {
  const Idle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Idle<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Status<$T>.idle()';
}


}




/// @nodoc


class Loading<T> implements Status<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Status<$T>.loading()';
}


}




/// @nodoc


class SuccessView<T> implements Status<T> {
  const SuccessView({required this.data});
  

 final  T data;

/// Create a copy of Status
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessViewCopyWith<T, SuccessView<T>> get copyWith => _$SuccessViewCopyWithImpl<T, SuccessView<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessView<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'Status<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessViewCopyWith<T,$Res> implements $StatusCopyWith<T, $Res> {
  factory $SuccessViewCopyWith(SuccessView<T> value, $Res Function(SuccessView<T>) _then) = _$SuccessViewCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessViewCopyWithImpl<T,$Res>
    implements $SuccessViewCopyWith<T, $Res> {
  _$SuccessViewCopyWithImpl(this._self, this._then);

  final SuccessView<T> _self;
  final $Res Function(SuccessView<T>) _then;

/// Create a copy of Status
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessView<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class FailureView<T> implements Status<T> {
  const FailureView({required this.reason});
  

 final  String reason;

/// Create a copy of Status
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FailureViewCopyWith<T, FailureView<T>> get copyWith => _$FailureViewCopyWithImpl<T, FailureView<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FailureView<T>&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'Status<$T>.failure(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $FailureViewCopyWith<T,$Res> implements $StatusCopyWith<T, $Res> {
  factory $FailureViewCopyWith(FailureView<T> value, $Res Function(FailureView<T>) _then) = _$FailureViewCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$FailureViewCopyWithImpl<T,$Res>
    implements $FailureViewCopyWith<T, $Res> {
  _$FailureViewCopyWithImpl(this._self, this._then);

  final FailureView<T> _self;
  final $Res Function(FailureView<T>) _then;

/// Create a copy of Status
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(FailureView<T>(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
