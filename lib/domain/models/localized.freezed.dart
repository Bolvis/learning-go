// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'localized.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Localized<T> {

 Map<String, T> get values;
/// Create a copy of Localized
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalizedCopyWith<T, Localized<T>> get copyWith => _$LocalizedCopyWithImpl<T, Localized<T>>(this as Localized<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Localized<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Localized<T>&&const DeepCollectionEquality().equals(other.values, _this.values));
}


@override
int get hashCode {
  final _this = this as Localized<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as Localized<T>;
  return 'Localized<$T>(values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $LocalizedCopyWith<T,$Res>  {
  factory $LocalizedCopyWith(Localized<T> value, $Res Function(Localized<T>) _then) = _$LocalizedCopyWithImpl;
@useResult
$Res call({
 Map<String, T> values
});




}
/// @nodoc
class _$LocalizedCopyWithImpl<T,$Res>
    implements $LocalizedCopyWith<T, $Res> {
  _$LocalizedCopyWithImpl(this._self, this._then);

  final Localized<T> _self;
  final $Res Function(Localized<T>) _then;

/// Create a copy of Localized
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? values = null,}) {
  return _then(Localized(
null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as Map<String, T>,
  ));
}

}


/// Adds pattern-matching-related methods to [Localized].
extension LocalizedPatterns<T> on Localized<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Localized<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Localized() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Localized<T> value)  $default,){
final _that = this;
switch (_that) {
case _Localized():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Localized<T> value)?  $default,){
final _that = this;
switch (_that) {
case _Localized() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, T> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Localized() when $default != null:
return $default(_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, T> values)  $default,) {final _that = this;
switch (_that) {
case _Localized():
return $default(_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, T> values)?  $default,) {final _that = this;
switch (_that) {
case _Localized() when $default != null:
return $default(_that.values);case _:
  return null;

}
}

}

/// @nodoc


class _Localized<T> extends Localized<T> {
  const _Localized( Map<String, T> values): _values = values,super._();
  

 final  Map<String, T> _values;
@override Map<String, T> get values {
  if (_values is EqualUnmodifiableMapView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_values);
}


/// Create a copy of Localized
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalizedCopyWith<T, _Localized<T>> get copyWith => __$LocalizedCopyWithImpl<T, _Localized<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Localized<T>&&const DeepCollectionEquality().equals(other.values, _values));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_values));
}

@override
String toString() {
    return 'Localized<$T>(values: $values)';
}


}

/// @nodoc
abstract mixin class _$LocalizedCopyWith<T,$Res> implements $LocalizedCopyWith<T, $Res> {
  factory _$LocalizedCopyWith(_Localized<T> value, $Res Function(_Localized<T>) _then) = __$LocalizedCopyWithImpl;
@override @useResult
$Res call({
 Map<String, T> values
});




}
/// @nodoc
class __$LocalizedCopyWithImpl<T,$Res>
    implements _$LocalizedCopyWith<T, $Res> {
  __$LocalizedCopyWithImpl(this._self, this._then);

  final _Localized<T> _self;
  final $Res Function(_Localized<T>) _then;

/// Create a copy of Localized
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? values = null,}) {
  return _then(_Localized<T>(
null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as Map<String, T>,
  ));
}


}

// dart format on
