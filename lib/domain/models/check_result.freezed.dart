// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckResult {

 int get checkCount;
/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckResultCopyWith<CheckResult> get copyWith => _$CheckResultCopyWithImpl<CheckResult>(this as CheckResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckResult&&(identical(other.checkCount, _this.checkCount) || other.checkCount == _this.checkCount));
}


@override
int get hashCode {
  final _this = this as CheckResult;
  return Object.hash(runtimeType,_this.checkCount);
}

@override
String toString() {
  final _this = this as CheckResult;
  return 'CheckResult(checkCount: ${_this.checkCount})';
}


}

/// @nodoc
abstract mixin class $CheckResultCopyWith<$Res>  {
  factory $CheckResultCopyWith(CheckResult value, $Res Function(CheckResult) _then) = _$CheckResultCopyWithImpl;
@useResult
$Res call({
 int checkCount
});




}
/// @nodoc
class _$CheckResultCopyWithImpl<$Res>
    implements $CheckResultCopyWith<$Res> {
  _$CheckResultCopyWithImpl(this._self, this._then);

  final CheckResult _self;
  final $Res Function(CheckResult) _then;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? checkCount = null,}) {
  return _then(_self.copyWith(
checkCount: null == checkCount ? _self.checkCount : checkCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckResult].
extension CheckResultPatterns on CheckResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CheckPassed value)?  passed,TResult Function( CheckFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CheckPassed() when passed != null:
return passed(_that);case CheckFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CheckPassed value)  passed,required TResult Function( CheckFailed value)  failed,}){
final _that = this;
switch (_that) {
case CheckPassed():
return passed(_that);case CheckFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CheckPassed value)?  passed,TResult? Function( CheckFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CheckPassed() when passed != null:
return passed(_that);case CheckFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int checkCount)?  passed,TResult Function( int checkNumber,  int checkCount,  String input,  String expectedOutput,  ProgramRun run)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CheckPassed() when passed != null:
return passed(_that.checkCount);case CheckFailed() when failed != null:
return failed(_that.checkNumber,_that.checkCount,_that.input,_that.expectedOutput,_that.run);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int checkCount)  passed,required TResult Function( int checkNumber,  int checkCount,  String input,  String expectedOutput,  ProgramRun run)  failed,}) {final _that = this;
switch (_that) {
case CheckPassed():
return passed(_that.checkCount);case CheckFailed():
return failed(_that.checkNumber,_that.checkCount,_that.input,_that.expectedOutput,_that.run);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int checkCount)?  passed,TResult? Function( int checkNumber,  int checkCount,  String input,  String expectedOutput,  ProgramRun run)?  failed,}) {final _that = this;
switch (_that) {
case CheckPassed() when passed != null:
return passed(_that.checkCount);case CheckFailed() when failed != null:
return failed(_that.checkNumber,_that.checkCount,_that.input,_that.expectedOutput,_that.run);case _:
  return null;

}
}

}

/// @nodoc


class CheckPassed implements CheckResult {
  const CheckPassed({required this.checkCount});
  

@override final  int checkCount;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckPassedCopyWith<CheckPassed> get copyWith => _$CheckPassedCopyWithImpl<CheckPassed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckPassed&&(identical(other.checkCount, checkCount) || other.checkCount == checkCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,checkCount);
}

@override
String toString() {
    return 'CheckResult.passed(checkCount: $checkCount)';
}


}

/// @nodoc
abstract mixin class $CheckPassedCopyWith<$Res> implements $CheckResultCopyWith<$Res> {
  factory $CheckPassedCopyWith(CheckPassed value, $Res Function(CheckPassed) _then) = _$CheckPassedCopyWithImpl;
@override @useResult
$Res call({
 int checkCount
});




}
/// @nodoc
class _$CheckPassedCopyWithImpl<$Res>
    implements $CheckPassedCopyWith<$Res> {
  _$CheckPassedCopyWithImpl(this._self, this._then);

  final CheckPassed _self;
  final $Res Function(CheckPassed) _then;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? checkCount = null,}) {
  return _then(CheckPassed(
checkCount: null == checkCount ? _self.checkCount : checkCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CheckFailed implements CheckResult {
  const CheckFailed({required this.checkNumber, required this.checkCount, required this.input, required this.expectedOutput, required this.run});
  

 final  int checkNumber;
@override final  int checkCount;
/// What was typed into the program.
 final  String input;
/// What a correct program prints.
 final  String expectedOutput;
/// What happened when the program ran with [input].
 final  ProgramRun run;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckFailedCopyWith<CheckFailed> get copyWith => _$CheckFailedCopyWithImpl<CheckFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckFailed&&(identical(other.checkNumber, checkNumber) || other.checkNumber == checkNumber)&&(identical(other.checkCount, checkCount) || other.checkCount == checkCount)&&(identical(other.input, input) || other.input == input)&&(identical(other.expectedOutput, expectedOutput) || other.expectedOutput == expectedOutput)&&(identical(other.run, run) || other.run == run));
}


@override
int get hashCode {
    return Object.hash(runtimeType,checkNumber,checkCount,input,expectedOutput,run);
}

@override
String toString() {
    return 'CheckResult.failed(checkNumber: $checkNumber, checkCount: $checkCount, input: $input, expectedOutput: $expectedOutput, run: $run)';
}


}

/// @nodoc
abstract mixin class $CheckFailedCopyWith<$Res> implements $CheckResultCopyWith<$Res> {
  factory $CheckFailedCopyWith(CheckFailed value, $Res Function(CheckFailed) _then) = _$CheckFailedCopyWithImpl;
@override @useResult
$Res call({
 int checkNumber, int checkCount, String input, String expectedOutput, ProgramRun run
});


$ProgramRunCopyWith<$Res> get run;

}
/// @nodoc
class _$CheckFailedCopyWithImpl<$Res>
    implements $CheckFailedCopyWith<$Res> {
  _$CheckFailedCopyWithImpl(this._self, this._then);

  final CheckFailed _self;
  final $Res Function(CheckFailed) _then;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? checkNumber = null,Object? checkCount = null,Object? input = null,Object? expectedOutput = null,Object? run = null,}) {
  return _then(CheckFailed(
checkNumber: null == checkNumber ? _self.checkNumber : checkNumber // ignore: cast_nullable_to_non_nullable
as int,checkCount: null == checkCount ? _self.checkCount : checkCount // ignore: cast_nullable_to_non_nullable
as int,input: null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as String,expectedOutput: null == expectedOutput ? _self.expectedOutput : expectedOutput // ignore: cast_nullable_to_non_nullable
as String,run: null == run ? _self.run : run // ignore: cast_nullable_to_non_nullable
as ProgramRun,
  ));
}

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgramRunCopyWith<$Res> get run {
  
  return $ProgramRunCopyWith<$Res>(_self.run, (value) {
    return _then(_self.copyWith(run: value));
  });
}
}

// dart format on
