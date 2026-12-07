// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Lesson {

 String get id; String get title; String get explanation; String get task;/// Code the learner starts from. Empty when there is none.
 String get starterCode;/// Hints, meant to be revealed one at a time.
 List<String> get hints;/// Example solution. Empty when the course provides none.
 String get solution;/// What running a correct program looks like.
 List<TerminalLine> get exampleRun;
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonCopyWith<Lesson> get copyWith => _$LessonCopyWithImpl<Lesson>(this as Lesson, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Lesson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lesson&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.task, _this.task) || other.task == _this.task)&&(identical(other.starterCode, _this.starterCode) || other.starterCode == _this.starterCode)&&const DeepCollectionEquality().equals(other.hints, _this.hints)&&(identical(other.solution, _this.solution) || other.solution == _this.solution)&&const DeepCollectionEquality().equals(other.exampleRun, _this.exampleRun));
}


@override
int get hashCode {
  final _this = this as Lesson;
  return Object.hash(runtimeType,_this.id,_this.title,_this.explanation,_this.task,_this.starterCode,const DeepCollectionEquality().hash(_this.hints),_this.solution,const DeepCollectionEquality().hash(_this.exampleRun));
}

@override
String toString() {
  final _this = this as Lesson;
  return 'Lesson(id: ${_this.id}, title: ${_this.title}, explanation: ${_this.explanation}, task: ${_this.task}, starterCode: ${_this.starterCode}, hints: ${_this.hints}, solution: ${_this.solution}, exampleRun: ${_this.exampleRun})';
}


}

/// @nodoc
abstract mixin class $LessonCopyWith<$Res>  {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) _then) = _$LessonCopyWithImpl;
@useResult
$Res call({
 String id, String title, String explanation, String task, String starterCode, List<String> hints, String solution, List<TerminalLine> exampleRun
});




}
/// @nodoc
class _$LessonCopyWithImpl<$Res>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._self, this._then);

  final Lesson _self;
  final $Res Function(Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? explanation = null,Object? task = null,Object? starterCode = null,Object? hints = null,Object? solution = null,Object? exampleRun = null,}) {
  return _then(Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,starterCode: null == starterCode ? _self.starterCode : starterCode // ignore: cast_nullable_to_non_nullable
as String,hints: null == hints ? _self.hints : hints // ignore: cast_nullable_to_non_nullable
as List<String>,solution: null == solution ? _self.solution : solution // ignore: cast_nullable_to_non_nullable
as String,exampleRun: null == exampleRun ? _self.exampleRun : exampleRun // ignore: cast_nullable_to_non_nullable
as List<TerminalLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [Lesson].
extension LessonPatterns on Lesson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lesson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lesson value)  $default,){
final _that = this;
switch (_that) {
case _Lesson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lesson value)?  $default,){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String explanation,  String task,  String starterCode,  List<String> hints,  String solution,  List<TerminalLine> exampleRun)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String explanation,  String task,  String starterCode,  List<String> hints,  String solution,  List<TerminalLine> exampleRun)  $default,) {final _that = this;
switch (_that) {
case _Lesson():
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String explanation,  String task,  String starterCode,  List<String> hints,  String solution,  List<TerminalLine> exampleRun)?  $default,) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun);case _:
  return null;

}
}

}

/// @nodoc


class _Lesson implements Lesson {
  const _Lesson({required this.id, required this.title, required this.explanation, required this.task, required this.starterCode, required  List<String> hints, required this.solution, required  List<TerminalLine> exampleRun}): _hints = hints,_exampleRun = exampleRun;
  

@override final  String id;
@override final  String title;
@override final  String explanation;
@override final  String task;
/// Code the learner starts from. Empty when there is none.
@override final  String starterCode;
/// Hints, meant to be revealed one at a time.
 final  List<String> _hints;
/// Hints, meant to be revealed one at a time.
@override List<String> get hints {
  if (_hints is EqualUnmodifiableListView) return _hints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hints);
}

/// Example solution. Empty when the course provides none.
@override final  String solution;
/// What running a correct program looks like.
 final  List<TerminalLine> _exampleRun;
/// What running a correct program looks like.
@override List<TerminalLine> get exampleRun {
  if (_exampleRun is EqualUnmodifiableListView) return _exampleRun;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exampleRun);
}


/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonCopyWith<_Lesson> get copyWith => __$LessonCopyWithImpl<_Lesson>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lesson&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.task, task) || other.task == task)&&(identical(other.starterCode, starterCode) || other.starterCode == starterCode)&&const DeepCollectionEquality().equals(other.hints, _hints)&&(identical(other.solution, solution) || other.solution == solution)&&const DeepCollectionEquality().equals(other.exampleRun, _exampleRun));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,explanation,task,starterCode,const DeepCollectionEquality().hash(_hints),solution,const DeepCollectionEquality().hash(_exampleRun));
}

@override
String toString() {
    return 'Lesson(id: $id, title: $title, explanation: $explanation, task: $task, starterCode: $starterCode, hints: $hints, solution: $solution, exampleRun: $exampleRun)';
}


}

/// @nodoc
abstract mixin class _$LessonCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$LessonCopyWith(_Lesson value, $Res Function(_Lesson) _then) = __$LessonCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String explanation, String task, String starterCode, List<String> hints, String solution, List<TerminalLine> exampleRun
});




}
/// @nodoc
class __$LessonCopyWithImpl<$Res>
    implements _$LessonCopyWith<$Res> {
  __$LessonCopyWithImpl(this._self, this._then);

  final _Lesson _self;
  final $Res Function(_Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? explanation = null,Object? task = null,Object? starterCode = null,Object? hints = null,Object? solution = null,Object? exampleRun = null,}) {
  return _then(_Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,starterCode: null == starterCode ? _self.starterCode : starterCode // ignore: cast_nullable_to_non_nullable
as String,hints: null == hints ? _self._hints : hints // ignore: cast_nullable_to_non_nullable
as List<String>,solution: null == solution ? _self.solution : solution // ignore: cast_nullable_to_non_nullable
as String,exampleRun: null == exampleRun ? _self._exampleRun : exampleRun // ignore: cast_nullable_to_non_nullable
as List<TerminalLine>,
  ));
}


}

// dart format on
