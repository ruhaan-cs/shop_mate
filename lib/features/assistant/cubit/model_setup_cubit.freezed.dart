// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model_setup_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ModelSetupState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelSetupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ModelSetupState()';
}


}

/// @nodoc
class $ModelSetupStateCopyWith<$Res>  {
$ModelSetupStateCopyWith(ModelSetupState _, $Res Function(ModelSetupState) __);
}


/// Adds pattern-matching-related methods to [ModelSetupState].
extension ModelSetupStatePatterns on ModelSetupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ModelChecking value)?  checking,TResult Function( ModelMissing value)?  missing,TResult Function( ModelIncomplete value)?  incomplete,TResult Function( ModelFound value)?  found,TResult Function( ModelLoading value)?  loading,TResult Function( ModelReady value)?  ready,TResult Function( ModelLoadFailed value)?  loadFailed,TResult Function( ModelFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ModelChecking() when checking != null:
return checking(_that);case ModelMissing() when missing != null:
return missing(_that);case ModelIncomplete() when incomplete != null:
return incomplete(_that);case ModelFound() when found != null:
return found(_that);case ModelLoading() when loading != null:
return loading(_that);case ModelReady() when ready != null:
return ready(_that);case ModelLoadFailed() when loadFailed != null:
return loadFailed(_that);case ModelFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ModelChecking value)  checking,required TResult Function( ModelMissing value)  missing,required TResult Function( ModelIncomplete value)  incomplete,required TResult Function( ModelFound value)  found,required TResult Function( ModelLoading value)  loading,required TResult Function( ModelReady value)  ready,required TResult Function( ModelLoadFailed value)  loadFailed,required TResult Function( ModelFailure value)  failure,}){
final _that = this;
switch (_that) {
case ModelChecking():
return checking(_that);case ModelMissing():
return missing(_that);case ModelIncomplete():
return incomplete(_that);case ModelFound():
return found(_that);case ModelLoading():
return loading(_that);case ModelReady():
return ready(_that);case ModelLoadFailed():
return loadFailed(_that);case ModelFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ModelChecking value)?  checking,TResult? Function( ModelMissing value)?  missing,TResult? Function( ModelIncomplete value)?  incomplete,TResult? Function( ModelFound value)?  found,TResult? Function( ModelLoading value)?  loading,TResult? Function( ModelReady value)?  ready,TResult? Function( ModelLoadFailed value)?  loadFailed,TResult? Function( ModelFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ModelChecking() when checking != null:
return checking(_that);case ModelMissing() when missing != null:
return missing(_that);case ModelIncomplete() when incomplete != null:
return incomplete(_that);case ModelFound() when found != null:
return found(_that);case ModelLoading() when loading != null:
return loading(_that);case ModelReady() when ready != null:
return ready(_that);case ModelLoadFailed() when loadFailed != null:
return loadFailed(_that);case ModelFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checking,TResult Function( ModelFile file)?  missing,TResult Function( ModelFile file)?  incomplete,TResult Function( ModelFile file)?  found,TResult Function( ModelFile file,  double? progress)?  loading,TResult Function()?  ready,TResult Function( ModelFile file)?  loadFailed,TResult Function( AppFailure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ModelChecking() when checking != null:
return checking();case ModelMissing() when missing != null:
return missing(_that.file);case ModelIncomplete() when incomplete != null:
return incomplete(_that.file);case ModelFound() when found != null:
return found(_that.file);case ModelLoading() when loading != null:
return loading(_that.file,_that.progress);case ModelReady() when ready != null:
return ready();case ModelLoadFailed() when loadFailed != null:
return loadFailed(_that.file);case ModelFailure() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checking,required TResult Function( ModelFile file)  missing,required TResult Function( ModelFile file)  incomplete,required TResult Function( ModelFile file)  found,required TResult Function( ModelFile file,  double? progress)  loading,required TResult Function()  ready,required TResult Function( ModelFile file)  loadFailed,required TResult Function( AppFailure failure)  failure,}) {final _that = this;
switch (_that) {
case ModelChecking():
return checking();case ModelMissing():
return missing(_that.file);case ModelIncomplete():
return incomplete(_that.file);case ModelFound():
return found(_that.file);case ModelLoading():
return loading(_that.file,_that.progress);case ModelReady():
return ready();case ModelLoadFailed():
return loadFailed(_that.file);case ModelFailure():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checking,TResult? Function( ModelFile file)?  missing,TResult? Function( ModelFile file)?  incomplete,TResult? Function( ModelFile file)?  found,TResult? Function( ModelFile file,  double? progress)?  loading,TResult? Function()?  ready,TResult? Function( ModelFile file)?  loadFailed,TResult? Function( AppFailure failure)?  failure,}) {final _that = this;
switch (_that) {
case ModelChecking() when checking != null:
return checking();case ModelMissing() when missing != null:
return missing(_that.file);case ModelIncomplete() when incomplete != null:
return incomplete(_that.file);case ModelFound() when found != null:
return found(_that.file);case ModelLoading() when loading != null:
return loading(_that.file,_that.progress);case ModelReady() when ready != null:
return ready();case ModelLoadFailed() when loadFailed != null:
return loadFailed(_that.file);case ModelFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ModelChecking implements ModelSetupState {
  const ModelChecking();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelChecking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ModelSetupState.checking()';
}


}




/// @nodoc


class ModelMissing implements ModelSetupState {
  const ModelMissing(this.file);
  

 final  ModelFile file;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelMissingCopyWith<ModelMissing> get copyWith => _$ModelMissingCopyWithImpl<ModelMissing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelMissing&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode => Object.hash(runtimeType,file);

@override
String toString() {
  return 'ModelSetupState.missing(file: $file)';
}


}

/// @nodoc
abstract mixin class $ModelMissingCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelMissingCopyWith(ModelMissing value, $Res Function(ModelMissing) _then) = _$ModelMissingCopyWithImpl;
@useResult
$Res call({
 ModelFile file
});


$ModelFileCopyWith<$Res> get file;

}
/// @nodoc
class _$ModelMissingCopyWithImpl<$Res>
    implements $ModelMissingCopyWith<$Res> {
  _$ModelMissingCopyWithImpl(this._self, this._then);

  final ModelMissing _self;
  final $Res Function(ModelMissing) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(ModelMissing(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ModelFile,
  ));
}

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFileCopyWith<$Res> get file {
  
  return $ModelFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class ModelIncomplete implements ModelSetupState {
  const ModelIncomplete(this.file);
  

 final  ModelFile file;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelIncompleteCopyWith<ModelIncomplete> get copyWith => _$ModelIncompleteCopyWithImpl<ModelIncomplete>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelIncomplete&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode => Object.hash(runtimeType,file);

@override
String toString() {
  return 'ModelSetupState.incomplete(file: $file)';
}


}

/// @nodoc
abstract mixin class $ModelIncompleteCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelIncompleteCopyWith(ModelIncomplete value, $Res Function(ModelIncomplete) _then) = _$ModelIncompleteCopyWithImpl;
@useResult
$Res call({
 ModelFile file
});


$ModelFileCopyWith<$Res> get file;

}
/// @nodoc
class _$ModelIncompleteCopyWithImpl<$Res>
    implements $ModelIncompleteCopyWith<$Res> {
  _$ModelIncompleteCopyWithImpl(this._self, this._then);

  final ModelIncomplete _self;
  final $Res Function(ModelIncomplete) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(ModelIncomplete(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ModelFile,
  ));
}

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFileCopyWith<$Res> get file {
  
  return $ModelFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class ModelFound implements ModelSetupState {
  const ModelFound(this.file);
  

 final  ModelFile file;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelFoundCopyWith<ModelFound> get copyWith => _$ModelFoundCopyWithImpl<ModelFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelFound&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode => Object.hash(runtimeType,file);

@override
String toString() {
  return 'ModelSetupState.found(file: $file)';
}


}

/// @nodoc
abstract mixin class $ModelFoundCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelFoundCopyWith(ModelFound value, $Res Function(ModelFound) _then) = _$ModelFoundCopyWithImpl;
@useResult
$Res call({
 ModelFile file
});


$ModelFileCopyWith<$Res> get file;

}
/// @nodoc
class _$ModelFoundCopyWithImpl<$Res>
    implements $ModelFoundCopyWith<$Res> {
  _$ModelFoundCopyWithImpl(this._self, this._then);

  final ModelFound _self;
  final $Res Function(ModelFound) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(ModelFound(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ModelFile,
  ));
}

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFileCopyWith<$Res> get file {
  
  return $ModelFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class ModelLoading implements ModelSetupState {
  const ModelLoading(this.file, {this.progress});
  

 final  ModelFile file;
 final  double? progress;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelLoadingCopyWith<ModelLoading> get copyWith => _$ModelLoadingCopyWithImpl<ModelLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelLoading&&(identical(other.file, file) || other.file == file)&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode => Object.hash(runtimeType,file,progress);

@override
String toString() {
  return 'ModelSetupState.loading(file: $file, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $ModelLoadingCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelLoadingCopyWith(ModelLoading value, $Res Function(ModelLoading) _then) = _$ModelLoadingCopyWithImpl;
@useResult
$Res call({
 ModelFile file, double? progress
});


$ModelFileCopyWith<$Res> get file;

}
/// @nodoc
class _$ModelLoadingCopyWithImpl<$Res>
    implements $ModelLoadingCopyWith<$Res> {
  _$ModelLoadingCopyWithImpl(this._self, this._then);

  final ModelLoading _self;
  final $Res Function(ModelLoading) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,Object? progress = freezed,}) {
  return _then(ModelLoading(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ModelFile,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFileCopyWith<$Res> get file {
  
  return $ModelFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class ModelReady implements ModelSetupState {
  const ModelReady();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ModelSetupState.ready()';
}


}




/// @nodoc


class ModelLoadFailed implements ModelSetupState {
  const ModelLoadFailed(this.file);
  

 final  ModelFile file;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelLoadFailedCopyWith<ModelLoadFailed> get copyWith => _$ModelLoadFailedCopyWithImpl<ModelLoadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelLoadFailed&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode => Object.hash(runtimeType,file);

@override
String toString() {
  return 'ModelSetupState.loadFailed(file: $file)';
}


}

/// @nodoc
abstract mixin class $ModelLoadFailedCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelLoadFailedCopyWith(ModelLoadFailed value, $Res Function(ModelLoadFailed) _then) = _$ModelLoadFailedCopyWithImpl;
@useResult
$Res call({
 ModelFile file
});


$ModelFileCopyWith<$Res> get file;

}
/// @nodoc
class _$ModelLoadFailedCopyWithImpl<$Res>
    implements $ModelLoadFailedCopyWith<$Res> {
  _$ModelLoadFailedCopyWithImpl(this._self, this._then);

  final ModelLoadFailed _self;
  final $Res Function(ModelLoadFailed) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(ModelLoadFailed(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ModelFile,
  ));
}

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModelFileCopyWith<$Res> get file {
  
  return $ModelFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class ModelFailure implements ModelSetupState {
  const ModelFailure(this.failure);
  

 final  AppFailure failure;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelFailureCopyWith<ModelFailure> get copyWith => _$ModelFailureCopyWithImpl<ModelFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'ModelSetupState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ModelFailureCopyWith<$Res> implements $ModelSetupStateCopyWith<$Res> {
  factory $ModelFailureCopyWith(ModelFailure value, $Res Function(ModelFailure) _then) = _$ModelFailureCopyWithImpl;
@useResult
$Res call({
 AppFailure failure
});




}
/// @nodoc
class _$ModelFailureCopyWithImpl<$Res>
    implements $ModelFailureCopyWith<$Res> {
  _$ModelFailureCopyWithImpl(this._self, this._then);

  final ModelFailure _self;
  final $Res Function(ModelFailure) _then;

/// Create a copy of ModelSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ModelFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure,
  ));
}


}

// dart format on
