// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blend_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlendProfile {

 String get id; String get name; String? get qrCodeIdentifier; String? get description; String? get imageUrl; bool get isActive; int get version; ProfileType get profileType; int get heaterTime; int get washingTime; int get fillingTime; List<BlendStep> get steps;
/// Create a copy of BlendProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlendProfileCopyWith<BlendProfile> get copyWith => _$BlendProfileCopyWithImpl<BlendProfile>(this as BlendProfile, _$identity);

  /// Serializes this BlendProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlendProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.qrCodeIdentifier, qrCodeIdentifier) || other.qrCodeIdentifier == qrCodeIdentifier)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.version, version) || other.version == version)&&(identical(other.profileType, profileType) || other.profileType == profileType)&&(identical(other.heaterTime, heaterTime) || other.heaterTime == heaterTime)&&(identical(other.washingTime, washingTime) || other.washingTime == washingTime)&&(identical(other.fillingTime, fillingTime) || other.fillingTime == fillingTime)&&const DeepCollectionEquality().equals(other.steps, steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,qrCodeIdentifier,description,imageUrl,isActive,version,profileType,heaterTime,washingTime,fillingTime,const DeepCollectionEquality().hash(steps));

@override
String toString() {
  return 'BlendProfile(id: $id, name: $name, qrCodeIdentifier: $qrCodeIdentifier, description: $description, imageUrl: $imageUrl, isActive: $isActive, version: $version, profileType: $profileType, heaterTime: $heaterTime, washingTime: $washingTime, fillingTime: $fillingTime, steps: $steps)';
}


}

/// @nodoc
abstract mixin class $BlendProfileCopyWith<$Res>  {
  factory $BlendProfileCopyWith(BlendProfile value, $Res Function(BlendProfile) _then) = _$BlendProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? qrCodeIdentifier, String? description, String? imageUrl, bool isActive, int version, ProfileType profileType, int heaterTime, int washingTime, int fillingTime, List<BlendStep> steps
});




}
/// @nodoc
class _$BlendProfileCopyWithImpl<$Res>
    implements $BlendProfileCopyWith<$Res> {
  _$BlendProfileCopyWithImpl(this._self, this._then);

  final BlendProfile _self;
  final $Res Function(BlendProfile) _then;

/// Create a copy of BlendProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? qrCodeIdentifier = freezed,Object? description = freezed,Object? imageUrl = freezed,Object? isActive = null,Object? version = null,Object? profileType = null,Object? heaterTime = null,Object? washingTime = null,Object? fillingTime = null,Object? steps = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qrCodeIdentifier: freezed == qrCodeIdentifier ? _self.qrCodeIdentifier : qrCodeIdentifier // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,profileType: null == profileType ? _self.profileType : profileType // ignore: cast_nullable_to_non_nullable
as ProfileType,heaterTime: null == heaterTime ? _self.heaterTime : heaterTime // ignore: cast_nullable_to_non_nullable
as int,washingTime: null == washingTime ? _self.washingTime : washingTime // ignore: cast_nullable_to_non_nullable
as int,fillingTime: null == fillingTime ? _self.fillingTime : fillingTime // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<BlendStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [BlendProfile].
extension BlendProfilePatterns on BlendProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlendProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlendProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlendProfile value)  $default,){
final _that = this;
switch (_that) {
case _BlendProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlendProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BlendProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? qrCodeIdentifier,  String? description,  String? imageUrl,  bool isActive,  int version,  ProfileType profileType,  int heaterTime,  int washingTime,  int fillingTime,  List<BlendStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlendProfile() when $default != null:
return $default(_that.id,_that.name,_that.qrCodeIdentifier,_that.description,_that.imageUrl,_that.isActive,_that.version,_that.profileType,_that.heaterTime,_that.washingTime,_that.fillingTime,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? qrCodeIdentifier,  String? description,  String? imageUrl,  bool isActive,  int version,  ProfileType profileType,  int heaterTime,  int washingTime,  int fillingTime,  List<BlendStep> steps)  $default,) {final _that = this;
switch (_that) {
case _BlendProfile():
return $default(_that.id,_that.name,_that.qrCodeIdentifier,_that.description,_that.imageUrl,_that.isActive,_that.version,_that.profileType,_that.heaterTime,_that.washingTime,_that.fillingTime,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? qrCodeIdentifier,  String? description,  String? imageUrl,  bool isActive,  int version,  ProfileType profileType,  int heaterTime,  int washingTime,  int fillingTime,  List<BlendStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _BlendProfile() when $default != null:
return $default(_that.id,_that.name,_that.qrCodeIdentifier,_that.description,_that.imageUrl,_that.isActive,_that.version,_that.profileType,_that.heaterTime,_that.washingTime,_that.fillingTime,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BlendProfile extends BlendProfile {
  const _BlendProfile({required this.id, required this.name, this.qrCodeIdentifier, this.description, this.imageUrl, this.isActive = true, this.version = 1, required this.profileType, this.heaterTime = 3000, this.washingTime = 5000, this.fillingTime = 500, required final  List<BlendStep> steps}): _steps = steps,super._();
  factory _BlendProfile.fromJson(Map<String, dynamic> json) => _$BlendProfileFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? qrCodeIdentifier;
@override final  String? description;
@override final  String? imageUrl;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int version;
@override final  ProfileType profileType;
@override@JsonKey() final  int heaterTime;
@override@JsonKey() final  int washingTime;
@override@JsonKey() final  int fillingTime;
 final  List<BlendStep> _steps;
@override List<BlendStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of BlendProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlendProfileCopyWith<_BlendProfile> get copyWith => __$BlendProfileCopyWithImpl<_BlendProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BlendProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlendProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.qrCodeIdentifier, qrCodeIdentifier) || other.qrCodeIdentifier == qrCodeIdentifier)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.version, version) || other.version == version)&&(identical(other.profileType, profileType) || other.profileType == profileType)&&(identical(other.heaterTime, heaterTime) || other.heaterTime == heaterTime)&&(identical(other.washingTime, washingTime) || other.washingTime == washingTime)&&(identical(other.fillingTime, fillingTime) || other.fillingTime == fillingTime)&&const DeepCollectionEquality().equals(other._steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,qrCodeIdentifier,description,imageUrl,isActive,version,profileType,heaterTime,washingTime,fillingTime,const DeepCollectionEquality().hash(_steps));

@override
String toString() {
  return 'BlendProfile(id: $id, name: $name, qrCodeIdentifier: $qrCodeIdentifier, description: $description, imageUrl: $imageUrl, isActive: $isActive, version: $version, profileType: $profileType, heaterTime: $heaterTime, washingTime: $washingTime, fillingTime: $fillingTime, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$BlendProfileCopyWith<$Res> implements $BlendProfileCopyWith<$Res> {
  factory _$BlendProfileCopyWith(_BlendProfile value, $Res Function(_BlendProfile) _then) = __$BlendProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? qrCodeIdentifier, String? description, String? imageUrl, bool isActive, int version, ProfileType profileType, int heaterTime, int washingTime, int fillingTime, List<BlendStep> steps
});




}
/// @nodoc
class __$BlendProfileCopyWithImpl<$Res>
    implements _$BlendProfileCopyWith<$Res> {
  __$BlendProfileCopyWithImpl(this._self, this._then);

  final _BlendProfile _self;
  final $Res Function(_BlendProfile) _then;

/// Create a copy of BlendProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? qrCodeIdentifier = freezed,Object? description = freezed,Object? imageUrl = freezed,Object? isActive = null,Object? version = null,Object? profileType = null,Object? heaterTime = null,Object? washingTime = null,Object? fillingTime = null,Object? steps = null,}) {
  return _then(_BlendProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qrCodeIdentifier: freezed == qrCodeIdentifier ? _self.qrCodeIdentifier : qrCodeIdentifier // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,profileType: null == profileType ? _self.profileType : profileType // ignore: cast_nullable_to_non_nullable
as ProfileType,heaterTime: null == heaterTime ? _self.heaterTime : heaterTime // ignore: cast_nullable_to_non_nullable
as int,washingTime: null == washingTime ? _self.washingTime : washingTime // ignore: cast_nullable_to_non_nullable
as int,fillingTime: null == fillingTime ? _self.fillingTime : fillingTime // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<BlendStep>,
  ));
}


}


/// @nodoc
mixin _$BlendStep {

 int get stepNumber; int get blendingMotorSpeed; int get setPosition; int get linearMotorVelocity; int get dwellTime; bool get heaterControlCmd; bool get blendingMotorCmd; bool get waterFillingCmd;
/// Create a copy of BlendStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlendStepCopyWith<BlendStep> get copyWith => _$BlendStepCopyWithImpl<BlendStep>(this as BlendStep, _$identity);

  /// Serializes this BlendStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlendStep&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.blendingMotorSpeed, blendingMotorSpeed) || other.blendingMotorSpeed == blendingMotorSpeed)&&(identical(other.setPosition, setPosition) || other.setPosition == setPosition)&&(identical(other.linearMotorVelocity, linearMotorVelocity) || other.linearMotorVelocity == linearMotorVelocity)&&(identical(other.dwellTime, dwellTime) || other.dwellTime == dwellTime)&&(identical(other.heaterControlCmd, heaterControlCmd) || other.heaterControlCmd == heaterControlCmd)&&(identical(other.blendingMotorCmd, blendingMotorCmd) || other.blendingMotorCmd == blendingMotorCmd)&&(identical(other.waterFillingCmd, waterFillingCmd) || other.waterFillingCmd == waterFillingCmd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stepNumber,blendingMotorSpeed,setPosition,linearMotorVelocity,dwellTime,heaterControlCmd,blendingMotorCmd,waterFillingCmd);

@override
String toString() {
  return 'BlendStep(stepNumber: $stepNumber, blendingMotorSpeed: $blendingMotorSpeed, setPosition: $setPosition, linearMotorVelocity: $linearMotorVelocity, dwellTime: $dwellTime, heaterControlCmd: $heaterControlCmd, blendingMotorCmd: $blendingMotorCmd, waterFillingCmd: $waterFillingCmd)';
}


}

/// @nodoc
abstract mixin class $BlendStepCopyWith<$Res>  {
  factory $BlendStepCopyWith(BlendStep value, $Res Function(BlendStep) _then) = _$BlendStepCopyWithImpl;
@useResult
$Res call({
 int stepNumber, int blendingMotorSpeed, int setPosition, int linearMotorVelocity, int dwellTime, bool heaterControlCmd, bool blendingMotorCmd, bool waterFillingCmd
});




}
/// @nodoc
class _$BlendStepCopyWithImpl<$Res>
    implements $BlendStepCopyWith<$Res> {
  _$BlendStepCopyWithImpl(this._self, this._then);

  final BlendStep _self;
  final $Res Function(BlendStep) _then;

/// Create a copy of BlendStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepNumber = null,Object? blendingMotorSpeed = null,Object? setPosition = null,Object? linearMotorVelocity = null,Object? dwellTime = null,Object? heaterControlCmd = null,Object? blendingMotorCmd = null,Object? waterFillingCmd = null,}) {
  return _then(_self.copyWith(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,blendingMotorSpeed: null == blendingMotorSpeed ? _self.blendingMotorSpeed : blendingMotorSpeed // ignore: cast_nullable_to_non_nullable
as int,setPosition: null == setPosition ? _self.setPosition : setPosition // ignore: cast_nullable_to_non_nullable
as int,linearMotorVelocity: null == linearMotorVelocity ? _self.linearMotorVelocity : linearMotorVelocity // ignore: cast_nullable_to_non_nullable
as int,dwellTime: null == dwellTime ? _self.dwellTime : dwellTime // ignore: cast_nullable_to_non_nullable
as int,heaterControlCmd: null == heaterControlCmd ? _self.heaterControlCmd : heaterControlCmd // ignore: cast_nullable_to_non_nullable
as bool,blendingMotorCmd: null == blendingMotorCmd ? _self.blendingMotorCmd : blendingMotorCmd // ignore: cast_nullable_to_non_nullable
as bool,waterFillingCmd: null == waterFillingCmd ? _self.waterFillingCmd : waterFillingCmd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BlendStep].
extension BlendStepPatterns on BlendStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlendStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlendStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlendStep value)  $default,){
final _that = this;
switch (_that) {
case _BlendStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlendStep value)?  $default,){
final _that = this;
switch (_that) {
case _BlendStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stepNumber,  int blendingMotorSpeed,  int setPosition,  int linearMotorVelocity,  int dwellTime,  bool heaterControlCmd,  bool blendingMotorCmd,  bool waterFillingCmd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlendStep() when $default != null:
return $default(_that.stepNumber,_that.blendingMotorSpeed,_that.setPosition,_that.linearMotorVelocity,_that.dwellTime,_that.heaterControlCmd,_that.blendingMotorCmd,_that.waterFillingCmd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stepNumber,  int blendingMotorSpeed,  int setPosition,  int linearMotorVelocity,  int dwellTime,  bool heaterControlCmd,  bool blendingMotorCmd,  bool waterFillingCmd)  $default,) {final _that = this;
switch (_that) {
case _BlendStep():
return $default(_that.stepNumber,_that.blendingMotorSpeed,_that.setPosition,_that.linearMotorVelocity,_that.dwellTime,_that.heaterControlCmd,_that.blendingMotorCmd,_that.waterFillingCmd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stepNumber,  int blendingMotorSpeed,  int setPosition,  int linearMotorVelocity,  int dwellTime,  bool heaterControlCmd,  bool blendingMotorCmd,  bool waterFillingCmd)?  $default,) {final _that = this;
switch (_that) {
case _BlendStep() when $default != null:
return $default(_that.stepNumber,_that.blendingMotorSpeed,_that.setPosition,_that.linearMotorVelocity,_that.dwellTime,_that.heaterControlCmd,_that.blendingMotorCmd,_that.waterFillingCmd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BlendStep extends BlendStep {
  const _BlendStep({required this.stepNumber, this.blendingMotorSpeed = 0, this.setPosition = 0, this.linearMotorVelocity = 0, this.dwellTime = 0, this.heaterControlCmd = false, this.blendingMotorCmd = false, this.waterFillingCmd = false}): super._();
  factory _BlendStep.fromJson(Map<String, dynamic> json) => _$BlendStepFromJson(json);

@override final  int stepNumber;
@override@JsonKey() final  int blendingMotorSpeed;
@override@JsonKey() final  int setPosition;
@override@JsonKey() final  int linearMotorVelocity;
@override@JsonKey() final  int dwellTime;
@override@JsonKey() final  bool heaterControlCmd;
@override@JsonKey() final  bool blendingMotorCmd;
@override@JsonKey() final  bool waterFillingCmd;

/// Create a copy of BlendStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlendStepCopyWith<_BlendStep> get copyWith => __$BlendStepCopyWithImpl<_BlendStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BlendStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlendStep&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.blendingMotorSpeed, blendingMotorSpeed) || other.blendingMotorSpeed == blendingMotorSpeed)&&(identical(other.setPosition, setPosition) || other.setPosition == setPosition)&&(identical(other.linearMotorVelocity, linearMotorVelocity) || other.linearMotorVelocity == linearMotorVelocity)&&(identical(other.dwellTime, dwellTime) || other.dwellTime == dwellTime)&&(identical(other.heaterControlCmd, heaterControlCmd) || other.heaterControlCmd == heaterControlCmd)&&(identical(other.blendingMotorCmd, blendingMotorCmd) || other.blendingMotorCmd == blendingMotorCmd)&&(identical(other.waterFillingCmd, waterFillingCmd) || other.waterFillingCmd == waterFillingCmd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stepNumber,blendingMotorSpeed,setPosition,linearMotorVelocity,dwellTime,heaterControlCmd,blendingMotorCmd,waterFillingCmd);

@override
String toString() {
  return 'BlendStep(stepNumber: $stepNumber, blendingMotorSpeed: $blendingMotorSpeed, setPosition: $setPosition, linearMotorVelocity: $linearMotorVelocity, dwellTime: $dwellTime, heaterControlCmd: $heaterControlCmd, blendingMotorCmd: $blendingMotorCmd, waterFillingCmd: $waterFillingCmd)';
}


}

/// @nodoc
abstract mixin class _$BlendStepCopyWith<$Res> implements $BlendStepCopyWith<$Res> {
  factory _$BlendStepCopyWith(_BlendStep value, $Res Function(_BlendStep) _then) = __$BlendStepCopyWithImpl;
@override @useResult
$Res call({
 int stepNumber, int blendingMotorSpeed, int setPosition, int linearMotorVelocity, int dwellTime, bool heaterControlCmd, bool blendingMotorCmd, bool waterFillingCmd
});




}
/// @nodoc
class __$BlendStepCopyWithImpl<$Res>
    implements _$BlendStepCopyWith<$Res> {
  __$BlendStepCopyWithImpl(this._self, this._then);

  final _BlendStep _self;
  final $Res Function(_BlendStep) _then;

/// Create a copy of BlendStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepNumber = null,Object? blendingMotorSpeed = null,Object? setPosition = null,Object? linearMotorVelocity = null,Object? dwellTime = null,Object? heaterControlCmd = null,Object? blendingMotorCmd = null,Object? waterFillingCmd = null,}) {
  return _then(_BlendStep(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,blendingMotorSpeed: null == blendingMotorSpeed ? _self.blendingMotorSpeed : blendingMotorSpeed // ignore: cast_nullable_to_non_nullable
as int,setPosition: null == setPosition ? _self.setPosition : setPosition // ignore: cast_nullable_to_non_nullable
as int,linearMotorVelocity: null == linearMotorVelocity ? _self.linearMotorVelocity : linearMotorVelocity // ignore: cast_nullable_to_non_nullable
as int,dwellTime: null == dwellTime ? _self.dwellTime : dwellTime // ignore: cast_nullable_to_non_nullable
as int,heaterControlCmd: null == heaterControlCmd ? _self.heaterControlCmd : heaterControlCmd // ignore: cast_nullable_to_non_nullable
as bool,blendingMotorCmd: null == blendingMotorCmd ? _self.blendingMotorCmd : blendingMotorCmd // ignore: cast_nullable_to_non_nullable
as bool,waterFillingCmd: null == waterFillingCmd ? _self.waterFillingCmd : waterFillingCmd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
