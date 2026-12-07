// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'terminal_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerminalLine {

 String get text; bool get isInput;
/// Create a copy of TerminalLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerminalLineCopyWith<TerminalLine> get copyWith => _$TerminalLineCopyWithImpl<TerminalLine>(this as TerminalLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TerminalLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerminalLine&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isInput, _this.isInput) || other.isInput == _this.isInput));
}


@override
int get hashCode {
  final _this = this as TerminalLine;
  return Object.hash(runtimeType,_this.text,_this.isInput);
}

@override
String toString() {
  final _this = this as TerminalLine;
  return 'TerminalLine(text: ${_this.text}, isInput: ${_this.isInput})';
}


}

/// @nodoc
abstract mixin class $TerminalLineCopyWith<$Res>  {
  factory $TerminalLineCopyWith(TerminalLine value, $Res Function(TerminalLine) _then) = _$TerminalLineCopyWithImpl;
@useResult
$Res call({
 String text, bool isInput
});




}
/// @nodoc
class _$TerminalLineCopyWithImpl<$Res>
    implements $TerminalLineCopyWith<$Res> {
  _$TerminalLineCopyWithImpl(this._self, this._then);

  final TerminalLine _self;
  final $Res Function(TerminalLine) _then;

/// Create a copy of TerminalLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? isInput = null,}) {
  return _then(TerminalLine(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isInput: null == isInput ? _self.isInput : isInput // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TerminalLine].
extension TerminalLinePatterns on TerminalLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerminalLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerminalLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerminalLine value)  $default,){
final _that = this;
switch (_that) {
case _TerminalLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerminalLine value)?  $default,){
final _that = this;
switch (_that) {
case _TerminalLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool isInput)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerminalLine() when $default != null:
return $default(_that.text,_that.isInput);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool isInput)  $default,) {final _that = this;
switch (_that) {
case _TerminalLine():
return $default(_that.text,_that.isInput);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool isInput)?  $default,) {final _that = this;
switch (_that) {
case _TerminalLine() when $default != null:
return $default(_that.text,_that.isInput);case _:
  return null;

}
}

}

/// @nodoc


class _TerminalLine implements TerminalLine {
  const _TerminalLine({required this.text, required this.isInput});
  

@override final  String text;
@override final  bool isInput;

/// Create a copy of TerminalLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerminalLineCopyWith<_TerminalLine> get copyWith => __$TerminalLineCopyWithImpl<_TerminalLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerminalLine&&(identical(other.text, text) || other.text == text)&&(identical(other.isInput, isInput) || other.isInput == isInput));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,isInput);
}

@override
String toString() {
    return 'TerminalLine(text: $text, isInput: $isInput)';
}


}

/// @nodoc
abstract mixin class _$TerminalLineCopyWith<$Res> implements $TerminalLineCopyWith<$Res> {
  factory _$TerminalLineCopyWith(_TerminalLine value, $Res Function(_TerminalLine) _then) = __$TerminalLineCopyWithImpl;
@override @useResult
$Res call({
 String text, bool isInput
});




}
/// @nodoc
class __$TerminalLineCopyWithImpl<$Res>
    implements _$TerminalLineCopyWith<$Res> {
  __$TerminalLineCopyWithImpl(this._self, this._then);

  final _TerminalLine _self;
  final $Res Function(_TerminalLine) _then;

/// Create a copy of TerminalLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? isInput = null,}) {
  return _then(_TerminalLine(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isInput: null == isInput ? _self.isInput : isInput // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
