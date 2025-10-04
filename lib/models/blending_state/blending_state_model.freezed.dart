// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blending_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BlendingState {

 int get machineState;// Maps to PIC register 40050 (0=Idle, 1=Running, 2=Fault)
 int get currentStep;// Maps to PIC register 40051 (1-9)
 String get activeProfileName; String get activeProfileId; bool get isConnected; String get lastError;
/// Create a copy of BlendingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlendingStateCopyWith<BlendingState> get copyWith => _$BlendingStateCopyWithImpl<BlendingState>(this as BlendingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlendingState&&(identical(other.machineState, machineState) || other.machineState == machineState)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.activeProfileName, activeProfileName) || other.activeProfileName == activeProfileName)&&(identical(other.activeProfileId, activeProfileId) || other.activeProfileId == activeProfileId)&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&(identical(other.lastError, lastError) || other.lastError == lastError));
}


@override
int get hashCode => Object.hash(runtimeType,machineState,currentStep,activeProfileName,activeProfileId,isConnected,lastError);

@override
String toString() {
  return 'BlendingState(machineState: $machineState, currentStep: $currentStep, activeProfileName: $activeProfileName, activeProfileId: $activeProfileId, isConnected: $isConnected, lastError: $lastError)';
}


}

/// @nodoc
abstract mixin class $BlendingStateCopyWith<$Res>  {
  factory $BlendingStateCopyWith(BlendingState value, $Res Function(BlendingState) _then) = _$BlendingStateCopyWithImpl;
@useResult
$Res call({
 int machineState, int currentStep, String activeProfileName, String activeProfileId, bool isConnected, String lastError
});




}
/// @nodoc
class _$BlendingStateCopyWithImpl<$Res>
    implements $BlendingStateCopyWith<$Res> {
  _$BlendingStateCopyWithImpl(this._self, this._then);

  final BlendingState _self;
  final $Res Function(BlendingState) _then;

/// Create a copy of BlendingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? machineState = null,Object? currentStep = null,Object? activeProfileName = null,Object? activeProfileId = null,Object? isConnected = null,Object? lastError = null,}) {
  return _then(_self.copyWith(
machineState: null == machineState ? _self.machineState : machineState // ignore: cast_nullable_to_non_nullable
as int,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,activeProfileName: null == activeProfileName ? _self.activeProfileName : activeProfileName // ignore: cast_nullable_to_non_nullable
as String,activeProfileId: null == activeProfileId ? _self.activeProfileId : activeProfileId // ignore: cast_nullable_to_non_nullable
as String,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,lastError: null == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BlendingState].
extension BlendingStatePatterns on BlendingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlendingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlendingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlendingState value)  $default,){
final _that = this;
switch (_that) {
case _BlendingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlendingState value)?  $default,){
final _that = this;
switch (_that) {
case _BlendingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int machineState,  int currentStep,  String activeProfileName,  String activeProfileId,  bool isConnected,  String lastError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlendingState() when $default != null:
return $default(_that.machineState,_that.currentStep,_that.activeProfileName,_that.activeProfileId,_that.isConnected,_that.lastError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int machineState,  int currentStep,  String activeProfileName,  String activeProfileId,  bool isConnected,  String lastError)  $default,) {final _that = this;
switch (_that) {
case _BlendingState():
return $default(_that.machineState,_that.currentStep,_that.activeProfileName,_that.activeProfileId,_that.isConnected,_that.lastError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int machineState,  int currentStep,  String activeProfileName,  String activeProfileId,  bool isConnected,  String lastError)?  $default,) {final _that = this;
switch (_that) {
case _BlendingState() when $default != null:
return $default(_that.machineState,_that.currentStep,_that.activeProfileName,_that.activeProfileId,_that.isConnected,_that.lastError);case _:
  return null;

}
}

}

/// @nodoc


class _BlendingState implements BlendingState {
  const _BlendingState({required this.machineState, required this.currentStep, required this.activeProfileName, required this.activeProfileId, required this.isConnected, required this.lastError});
  

@override final  int machineState;
// Maps to PIC register 40050 (0=Idle, 1=Running, 2=Fault)
@override final  int currentStep;
// Maps to PIC register 40051 (1-9)
@override final  String activeProfileName;
@override final  String activeProfileId;
@override final  bool isConnected;
@override final  String lastError;

/// Create a copy of BlendingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlendingStateCopyWith<_BlendingState> get copyWith => __$BlendingStateCopyWithImpl<_BlendingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlendingState&&(identical(other.machineState, machineState) || other.machineState == machineState)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.activeProfileName, activeProfileName) || other.activeProfileName == activeProfileName)&&(identical(other.activeProfileId, activeProfileId) || other.activeProfileId == activeProfileId)&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&(identical(other.lastError, lastError) || other.lastError == lastError));
}


@override
int get hashCode => Object.hash(runtimeType,machineState,currentStep,activeProfileName,activeProfileId,isConnected,lastError);

@override
String toString() {
  return 'BlendingState(machineState: $machineState, currentStep: $currentStep, activeProfileName: $activeProfileName, activeProfileId: $activeProfileId, isConnected: $isConnected, lastError: $lastError)';
}


}

/// @nodoc
abstract mixin class _$BlendingStateCopyWith<$Res> implements $BlendingStateCopyWith<$Res> {
  factory _$BlendingStateCopyWith(_BlendingState value, $Res Function(_BlendingState) _then) = __$BlendingStateCopyWithImpl;
@override @useResult
$Res call({
 int machineState, int currentStep, String activeProfileName, String activeProfileId, bool isConnected, String lastError
});




}
/// @nodoc
class __$BlendingStateCopyWithImpl<$Res>
    implements _$BlendingStateCopyWith<$Res> {
  __$BlendingStateCopyWithImpl(this._self, this._then);

  final _BlendingState _self;
  final $Res Function(_BlendingState) _then;

/// Create a copy of BlendingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? machineState = null,Object? currentStep = null,Object? activeProfileName = null,Object? activeProfileId = null,Object? isConnected = null,Object? lastError = null,}) {
  return _then(_BlendingState(
machineState: null == machineState ? _self.machineState : machineState // ignore: cast_nullable_to_non_nullable
as int,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,activeProfileName: null == activeProfileName ? _self.activeProfileName : activeProfileName // ignore: cast_nullable_to_non_nullable
as String,activeProfileId: null == activeProfileId ? _self.activeProfileId : activeProfileId // ignore: cast_nullable_to_non_nullable
as String,isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,lastError: null == lastError ? _self.lastError : lastError // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
