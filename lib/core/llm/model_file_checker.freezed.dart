// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model_file_checker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ModelFile {

/// Full path inside the app's documents directory.
 String get path;/// The app's bundle id, needed by the `devicectl` copy command.
 String get bundleId;/// Size on disk; null when the file doesn't exist.
 int? get sizeBytes;
/// Create a copy of ModelFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelFileCopyWith<ModelFile> get copyWith => _$ModelFileCopyWithImpl<ModelFile>(this as ModelFile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelFile&&(identical(other.path, path) || other.path == path)&&(identical(other.bundleId, bundleId) || other.bundleId == bundleId)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}


@override
int get hashCode => Object.hash(runtimeType,path,bundleId,sizeBytes);

@override
String toString() {
  return 'ModelFile(path: $path, bundleId: $bundleId, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class $ModelFileCopyWith<$Res>  {
  factory $ModelFileCopyWith(ModelFile value, $Res Function(ModelFile) _then) = _$ModelFileCopyWithImpl;
@useResult
$Res call({
 String path, String bundleId, int? sizeBytes
});




}
/// @nodoc
class _$ModelFileCopyWithImpl<$Res>
    implements $ModelFileCopyWith<$Res> {
  _$ModelFileCopyWithImpl(this._self, this._then);

  final ModelFile _self;
  final $Res Function(ModelFile) _then;

/// Create a copy of ModelFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? bundleId = null,Object? sizeBytes = freezed,}) {
  return _then(_self.copyWith(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,bundleId: null == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ModelFile].
extension ModelFilePatterns on ModelFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModelFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModelFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModelFile value)  $default,){
final _that = this;
switch (_that) {
case _ModelFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModelFile value)?  $default,){
final _that = this;
switch (_that) {
case _ModelFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String bundleId,  int? sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModelFile() when $default != null:
return $default(_that.path,_that.bundleId,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String bundleId,  int? sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _ModelFile():
return $default(_that.path,_that.bundleId,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String bundleId,  int? sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _ModelFile() when $default != null:
return $default(_that.path,_that.bundleId,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc


class _ModelFile implements ModelFile {
  const _ModelFile({required this.path, required this.bundleId, this.sizeBytes});
  

/// Full path inside the app's documents directory.
@override final  String path;
/// The app's bundle id, needed by the `devicectl` copy command.
@override final  String bundleId;
/// Size on disk; null when the file doesn't exist.
@override final  int? sizeBytes;

/// Create a copy of ModelFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModelFileCopyWith<_ModelFile> get copyWith => __$ModelFileCopyWithImpl<_ModelFile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModelFile&&(identical(other.path, path) || other.path == path)&&(identical(other.bundleId, bundleId) || other.bundleId == bundleId)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}


@override
int get hashCode => Object.hash(runtimeType,path,bundleId,sizeBytes);

@override
String toString() {
  return 'ModelFile(path: $path, bundleId: $bundleId, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$ModelFileCopyWith<$Res> implements $ModelFileCopyWith<$Res> {
  factory _$ModelFileCopyWith(_ModelFile value, $Res Function(_ModelFile) _then) = __$ModelFileCopyWithImpl;
@override @useResult
$Res call({
 String path, String bundleId, int? sizeBytes
});




}
/// @nodoc
class __$ModelFileCopyWithImpl<$Res>
    implements _$ModelFileCopyWith<$Res> {
  __$ModelFileCopyWithImpl(this._self, this._then);

  final _ModelFile _self;
  final $Res Function(_ModelFile) _then;

/// Create a copy of ModelFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? bundleId = null,Object? sizeBytes = freezed,}) {
  return _then(_ModelFile(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,bundleId: null == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
