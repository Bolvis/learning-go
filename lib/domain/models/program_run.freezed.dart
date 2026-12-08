// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'program_run.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgramRun {

 RunStatus get status;/// What the program printed (stdout).
 String get output;/// Compiler messages for [RunStatus.compileError], otherwise what the
/// program printed as errors (stderr).
 String get errors;/// The program's exit code; `null` when it never ran to the end.
 int? get exitCode;/// Whether the output was cut off because the program printed too
/// much.
 bool get isTruncated;
/// Create a copy of ProgramRun
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgramRunCopyWith<ProgramRun> get copyWith => _$ProgramRunCopyWithImpl<ProgramRun>(this as ProgramRun, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgramRun;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramRun&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.output, _this.output) || other.output == _this.output)&&(identical(other.errors, _this.errors) || other.errors == _this.errors)&&(identical(other.exitCode, _this.exitCode) || other.exitCode == _this.exitCode)&&(identical(other.isTruncated, _this.isTruncated) || other.isTruncated == _this.isTruncated));
}


@override
int get hashCode {
  final _this = this as ProgramRun;
  return Object.hash(runtimeType,_this.status,_this.output,_this.errors,_this.exitCode,_this.isTruncated);
}

@override
String toString() {
  final _this = this as ProgramRun;
  return 'ProgramRun(status: ${_this.status}, output: ${_this.output}, errors: ${_this.errors}, exitCode: ${_this.exitCode}, isTruncated: ${_this.isTruncated})';
}


}

/// @nodoc
abstract mixin class $ProgramRunCopyWith<$Res>  {
  factory $ProgramRunCopyWith(ProgramRun value, $Res Function(ProgramRun) _then) = _$ProgramRunCopyWithImpl;
@useResult
$Res call({
 RunStatus status, String output, String errors, int? exitCode, bool isTruncated
});




}
/// @nodoc
class _$ProgramRunCopyWithImpl<$Res>
    implements $ProgramRunCopyWith<$Res> {
  _$ProgramRunCopyWithImpl(this._self, this._then);

  final ProgramRun _self;
  final $Res Function(ProgramRun) _then;

/// Create a copy of ProgramRun
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? output = null,Object? errors = null,Object? exitCode = freezed,Object? isTruncated = null,}) {
  return _then(ProgramRun(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RunStatus,output: null == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as String,exitCode: freezed == exitCode ? _self.exitCode : exitCode // ignore: cast_nullable_to_non_nullable
as int?,isTruncated: null == isTruncated ? _self.isTruncated : isTruncated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgramRun].
extension ProgramRunPatterns on ProgramRun {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgramRun value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgramRun() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgramRun value)  $default,){
final _that = this;
switch (_that) {
case _ProgramRun():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgramRun value)?  $default,){
final _that = this;
switch (_that) {
case _ProgramRun() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RunStatus status,  String output,  String errors,  int? exitCode,  bool isTruncated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgramRun() when $default != null:
return $default(_that.status,_that.output,_that.errors,_that.exitCode,_that.isTruncated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RunStatus status,  String output,  String errors,  int? exitCode,  bool isTruncated)  $default,) {final _that = this;
switch (_that) {
case _ProgramRun():
return $default(_that.status,_that.output,_that.errors,_that.exitCode,_that.isTruncated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RunStatus status,  String output,  String errors,  int? exitCode,  bool isTruncated)?  $default,) {final _that = this;
switch (_that) {
case _ProgramRun() when $default != null:
return $default(_that.status,_that.output,_that.errors,_that.exitCode,_that.isTruncated);case _:
  return null;

}
}

}

/// @nodoc


class _ProgramRun implements ProgramRun {
  const _ProgramRun({required this.status, this.output = '', this.errors = '', this.exitCode, this.isTruncated = false});
  

@override final  RunStatus status;
/// What the program printed (stdout).
@override@JsonKey() final  String output;
/// Compiler messages for [RunStatus.compileError], otherwise what the
/// program printed as errors (stderr).
@override@JsonKey() final  String errors;
/// The program's exit code; `null` when it never ran to the end.
@override final  int? exitCode;
/// Whether the output was cut off because the program printed too
/// much.
@override@JsonKey() final  bool isTruncated;

/// Create a copy of ProgramRun
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgramRunCopyWith<_ProgramRun> get copyWith => __$ProgramRunCopyWithImpl<_ProgramRun>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgramRun&&(identical(other.status, status) || other.status == status)&&(identical(other.output, output) || other.output == output)&&(identical(other.errors, errors) || other.errors == errors)&&(identical(other.exitCode, exitCode) || other.exitCode == exitCode)&&(identical(other.isTruncated, isTruncated) || other.isTruncated == isTruncated));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,output,errors,exitCode,isTruncated);
}

@override
String toString() {
    return 'ProgramRun(status: $status, output: $output, errors: $errors, exitCode: $exitCode, isTruncated: $isTruncated)';
}


}

/// @nodoc
abstract mixin class _$ProgramRunCopyWith<$Res> implements $ProgramRunCopyWith<$Res> {
  factory _$ProgramRunCopyWith(_ProgramRun value, $Res Function(_ProgramRun) _then) = __$ProgramRunCopyWithImpl;
@override @useResult
$Res call({
 RunStatus status, String output, String errors, int? exitCode, bool isTruncated
});




}
/// @nodoc
class __$ProgramRunCopyWithImpl<$Res>
    implements _$ProgramRunCopyWith<$Res> {
  __$ProgramRunCopyWithImpl(this._self, this._then);

  final _ProgramRun _self;
  final $Res Function(_ProgramRun) _then;

/// Create a copy of ProgramRun
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? output = null,Object? errors = null,Object? exitCode = freezed,Object? isTruncated = null,}) {
  return _then(_ProgramRun(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RunStatus,output: null == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as String,exitCode: freezed == exitCode ? _self.exitCode : exitCode // ignore: cast_nullable_to_non_nullable
as int?,isTruncated: null == isTruncated ? _self.isTruncated : isTruncated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
