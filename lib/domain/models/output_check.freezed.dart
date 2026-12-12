// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'output_check.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutputCheck {

/// What is typed into the program, one line per line. Empty when
/// nothing is.
 Localized<String> get input;/// What a correct program prints.
 Localized<String> get expectedOutput;
/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutputCheckCopyWith<OutputCheck> get copyWith => _$OutputCheckCopyWithImpl<OutputCheck>(this as OutputCheck, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OutputCheck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutputCheck&&(identical(other.input, _this.input) || other.input == _this.input)&&(identical(other.expectedOutput, _this.expectedOutput) || other.expectedOutput == _this.expectedOutput));
}


@override
int get hashCode {
  final _this = this as OutputCheck;
  return Object.hash(runtimeType,_this.input,_this.expectedOutput);
}

@override
String toString() {
  final _this = this as OutputCheck;
  return 'OutputCheck(input: ${_this.input}, expectedOutput: ${_this.expectedOutput})';
}


}

/// @nodoc
abstract mixin class $OutputCheckCopyWith<$Res>  {
  factory $OutputCheckCopyWith(OutputCheck value, $Res Function(OutputCheck) _then) = _$OutputCheckCopyWithImpl;
@useResult
$Res call({
 Localized<String> input, Localized<String> expectedOutput
});


$LocalizedCopyWith<String, $Res> get input;$LocalizedCopyWith<String, $Res> get expectedOutput;

}
/// @nodoc
class _$OutputCheckCopyWithImpl<$Res>
    implements $OutputCheckCopyWith<$Res> {
  _$OutputCheckCopyWithImpl(this._self, this._then);

  final OutputCheck _self;
  final $Res Function(OutputCheck) _then;

/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? input = null,Object? expectedOutput = null,}) {
  return _then(OutputCheck(
input: null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as Localized<String>,expectedOutput: null == expectedOutput ? _self.expectedOutput : expectedOutput // ignore: cast_nullable_to_non_nullable
as Localized<String>,
  ));
}
/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get input {
  
  return $LocalizedCopyWith<String, $Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get expectedOutput {
  
  return $LocalizedCopyWith<String, $Res>(_self.expectedOutput, (value) {
    return _then(_self.copyWith(expectedOutput: value));
  });
}
}


/// Adds pattern-matching-related methods to [OutputCheck].
extension OutputCheckPatterns on OutputCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutputCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutputCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutputCheck value)  $default,){
final _that = this;
switch (_that) {
case _OutputCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutputCheck value)?  $default,){
final _that = this;
switch (_that) {
case _OutputCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Localized<String> input,  Localized<String> expectedOutput)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutputCheck() when $default != null:
return $default(_that.input,_that.expectedOutput);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Localized<String> input,  Localized<String> expectedOutput)  $default,) {final _that = this;
switch (_that) {
case _OutputCheck():
return $default(_that.input,_that.expectedOutput);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Localized<String> input,  Localized<String> expectedOutput)?  $default,) {final _that = this;
switch (_that) {
case _OutputCheck() when $default != null:
return $default(_that.input,_that.expectedOutput);case _:
  return null;

}
}

}

/// @nodoc


class _OutputCheck implements OutputCheck {
  const _OutputCheck({required this.input, required this.expectedOutput});
  

/// What is typed into the program, one line per line. Empty when
/// nothing is.
@override final  Localized<String> input;
/// What a correct program prints.
@override final  Localized<String> expectedOutput;

/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutputCheckCopyWith<_OutputCheck> get copyWith => __$OutputCheckCopyWithImpl<_OutputCheck>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutputCheck&&(identical(other.input, input) || other.input == input)&&(identical(other.expectedOutput, expectedOutput) || other.expectedOutput == expectedOutput));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input,expectedOutput);
}

@override
String toString() {
    return 'OutputCheck(input: $input, expectedOutput: $expectedOutput)';
}


}

/// @nodoc
abstract mixin class _$OutputCheckCopyWith<$Res> implements $OutputCheckCopyWith<$Res> {
  factory _$OutputCheckCopyWith(_OutputCheck value, $Res Function(_OutputCheck) _then) = __$OutputCheckCopyWithImpl;
@override @useResult
$Res call({
 Localized<String> input, Localized<String> expectedOutput
});


@override $LocalizedCopyWith<String, $Res> get input;@override $LocalizedCopyWith<String, $Res> get expectedOutput;

}
/// @nodoc
class __$OutputCheckCopyWithImpl<$Res>
    implements _$OutputCheckCopyWith<$Res> {
  __$OutputCheckCopyWithImpl(this._self, this._then);

  final _OutputCheck _self;
  final $Res Function(_OutputCheck) _then;

/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? input = null,Object? expectedOutput = null,}) {
  return _then(_OutputCheck(
input: null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as Localized<String>,expectedOutput: null == expectedOutput ? _self.expectedOutput : expectedOutput // ignore: cast_nullable_to_non_nullable
as Localized<String>,
  ));
}

/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get input {
  
  return $LocalizedCopyWith<String, $Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}/// Create a copy of OutputCheck
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get expectedOutput {
  
  return $LocalizedCopyWith<String, $Res>(_self.expectedOutput, (value) {
    return _then(_self.copyWith(expectedOutput: value));
  });
}
}

// dart format on
