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

 String get id; Localized<String> get title; Localized<String> get explanation; Localized<String> get task;/// Code the learner starts from. Empty when there is none.
 Localized<String> get starterCode;/// Hints, meant to be revealed one at a time.
 Localized<List<String>> get hints;/// Example solution. Empty when the course provides none.
 Localized<String> get solution;/// What running a correct program looks like.
 Localized<List<TerminalLine>> get exampleRun;/// Cases the learner's program is checked against (ADR-0021). Empty
/// when the lesson can't be checked.
 List<OutputCheck> get checks;
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonCopyWith<Lesson> get copyWith => _$LessonCopyWithImpl<Lesson>(this as Lesson, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Lesson;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lesson&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.task, _this.task) || other.task == _this.task)&&(identical(other.starterCode, _this.starterCode) || other.starterCode == _this.starterCode)&&(identical(other.hints, _this.hints) || other.hints == _this.hints)&&(identical(other.solution, _this.solution) || other.solution == _this.solution)&&(identical(other.exampleRun, _this.exampleRun) || other.exampleRun == _this.exampleRun)&&const DeepCollectionEquality().equals(other.checks, _this.checks));
}


@override
int get hashCode {
  final _this = this as Lesson;
  return Object.hash(runtimeType,_this.id,_this.title,_this.explanation,_this.task,_this.starterCode,_this.hints,_this.solution,_this.exampleRun,const DeepCollectionEquality().hash(_this.checks));
}

@override
String toString() {
  final _this = this as Lesson;
  return 'Lesson(id: ${_this.id}, title: ${_this.title}, explanation: ${_this.explanation}, task: ${_this.task}, starterCode: ${_this.starterCode}, hints: ${_this.hints}, solution: ${_this.solution}, exampleRun: ${_this.exampleRun}, checks: ${_this.checks})';
}


}

/// @nodoc
abstract mixin class $LessonCopyWith<$Res>  {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) _then) = _$LessonCopyWithImpl;
@useResult
$Res call({
 String id, Localized<String> title, Localized<String> explanation, Localized<String> task, Localized<String> starterCode, Localized<List<String>> hints, Localized<String> solution, Localized<List<TerminalLine>> exampleRun, List<OutputCheck> checks
});


$LocalizedCopyWith<String, $Res> get title;$LocalizedCopyWith<String, $Res> get explanation;$LocalizedCopyWith<String, $Res> get task;$LocalizedCopyWith<String, $Res> get starterCode;$LocalizedCopyWith<List<String>, $Res> get hints;$LocalizedCopyWith<String, $Res> get solution;$LocalizedCopyWith<List<TerminalLine>, $Res> get exampleRun;

}
/// @nodoc
class _$LessonCopyWithImpl<$Res>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._self, this._then);

  final Lesson _self;
  final $Res Function(Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? explanation = null,Object? task = null,Object? starterCode = null,Object? hints = null,Object? solution = null,Object? exampleRun = null,Object? checks = null,}) {
  return _then(Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Localized<String>,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as Localized<String>,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Localized<String>,starterCode: null == starterCode ? _self.starterCode : starterCode // ignore: cast_nullable_to_non_nullable
as Localized<String>,hints: null == hints ? _self.hints : hints // ignore: cast_nullable_to_non_nullable
as Localized<List<String>>,solution: null == solution ? _self.solution : solution // ignore: cast_nullable_to_non_nullable
as Localized<String>,exampleRun: null == exampleRun ? _self.exampleRun : exampleRun // ignore: cast_nullable_to_non_nullable
as Localized<List<TerminalLine>>,checks: null == checks ? _self.checks : checks // ignore: cast_nullable_to_non_nullable
as List<OutputCheck>,
  ));
}
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get title {
  
  return $LocalizedCopyWith<String, $Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get explanation {
  
  return $LocalizedCopyWith<String, $Res>(_self.explanation, (value) {
    return _then(_self.copyWith(explanation: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get task {
  
  return $LocalizedCopyWith<String, $Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get starterCode {
  
  return $LocalizedCopyWith<String, $Res>(_self.starterCode, (value) {
    return _then(_self.copyWith(starterCode: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<List<String>, $Res> get hints {
  
  return $LocalizedCopyWith<List<String>, $Res>(_self.hints, (value) {
    return _then(_self.copyWith(hints: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get solution {
  
  return $LocalizedCopyWith<String, $Res>(_self.solution, (value) {
    return _then(_self.copyWith(solution: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<List<TerminalLine>, $Res> get exampleRun {
  
  return $LocalizedCopyWith<List<TerminalLine>, $Res>(_self.exampleRun, (value) {
    return _then(_self.copyWith(exampleRun: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Localized<String> title,  Localized<String> explanation,  Localized<String> task,  Localized<String> starterCode,  Localized<List<String>> hints,  Localized<String> solution,  Localized<List<TerminalLine>> exampleRun,  List<OutputCheck> checks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun,_that.checks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Localized<String> title,  Localized<String> explanation,  Localized<String> task,  Localized<String> starterCode,  Localized<List<String>> hints,  Localized<String> solution,  Localized<List<TerminalLine>> exampleRun,  List<OutputCheck> checks)  $default,) {final _that = this;
switch (_that) {
case _Lesson():
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun,_that.checks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Localized<String> title,  Localized<String> explanation,  Localized<String> task,  Localized<String> starterCode,  Localized<List<String>> hints,  Localized<String> solution,  Localized<List<TerminalLine>> exampleRun,  List<OutputCheck> checks)?  $default,) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.explanation,_that.task,_that.starterCode,_that.hints,_that.solution,_that.exampleRun,_that.checks);case _:
  return null;

}
}

}

/// @nodoc


class _Lesson implements Lesson {
  const _Lesson({required this.id, required this.title, required this.explanation, required this.task, required this.starterCode, required this.hints, required this.solution, required this.exampleRun,  List<OutputCheck> checks = const <OutputCheck>[]}): _checks = checks;
  

@override final  String id;
@override final  Localized<String> title;
@override final  Localized<String> explanation;
@override final  Localized<String> task;
/// Code the learner starts from. Empty when there is none.
@override final  Localized<String> starterCode;
/// Hints, meant to be revealed one at a time.
@override final  Localized<List<String>> hints;
/// Example solution. Empty when the course provides none.
@override final  Localized<String> solution;
/// What running a correct program looks like.
@override final  Localized<List<TerminalLine>> exampleRun;
/// Cases the learner's program is checked against (ADR-0021). Empty
/// when the lesson can't be checked.
 final  List<OutputCheck> _checks;
/// Cases the learner's program is checked against (ADR-0021). Empty
/// when the lesson can't be checked.
@override@JsonKey() List<OutputCheck> get checks {
  if (_checks is EqualUnmodifiableListView) return _checks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checks);
}


/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonCopyWith<_Lesson> get copyWith => __$LessonCopyWithImpl<_Lesson>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lesson&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.task, task) || other.task == task)&&(identical(other.starterCode, starterCode) || other.starterCode == starterCode)&&(identical(other.hints, hints) || other.hints == hints)&&(identical(other.solution, solution) || other.solution == solution)&&(identical(other.exampleRun, exampleRun) || other.exampleRun == exampleRun)&&const DeepCollectionEquality().equals(other.checks, _checks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,explanation,task,starterCode,hints,solution,exampleRun,const DeepCollectionEquality().hash(_checks));
}

@override
String toString() {
    return 'Lesson(id: $id, title: $title, explanation: $explanation, task: $task, starterCode: $starterCode, hints: $hints, solution: $solution, exampleRun: $exampleRun, checks: $checks)';
}


}

/// @nodoc
abstract mixin class _$LessonCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$LessonCopyWith(_Lesson value, $Res Function(_Lesson) _then) = __$LessonCopyWithImpl;
@override @useResult
$Res call({
 String id, Localized<String> title, Localized<String> explanation, Localized<String> task, Localized<String> starterCode, Localized<List<String>> hints, Localized<String> solution, Localized<List<TerminalLine>> exampleRun, List<OutputCheck> checks
});


@override $LocalizedCopyWith<String, $Res> get title;@override $LocalizedCopyWith<String, $Res> get explanation;@override $LocalizedCopyWith<String, $Res> get task;@override $LocalizedCopyWith<String, $Res> get starterCode;@override $LocalizedCopyWith<List<String>, $Res> get hints;@override $LocalizedCopyWith<String, $Res> get solution;@override $LocalizedCopyWith<List<TerminalLine>, $Res> get exampleRun;

}
/// @nodoc
class __$LessonCopyWithImpl<$Res>
    implements _$LessonCopyWith<$Res> {
  __$LessonCopyWithImpl(this._self, this._then);

  final _Lesson _self;
  final $Res Function(_Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? explanation = null,Object? task = null,Object? starterCode = null,Object? hints = null,Object? solution = null,Object? exampleRun = null,Object? checks = null,}) {
  return _then(_Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Localized<String>,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as Localized<String>,task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Localized<String>,starterCode: null == starterCode ? _self.starterCode : starterCode // ignore: cast_nullable_to_non_nullable
as Localized<String>,hints: null == hints ? _self.hints : hints // ignore: cast_nullable_to_non_nullable
as Localized<List<String>>,solution: null == solution ? _self.solution : solution // ignore: cast_nullable_to_non_nullable
as Localized<String>,exampleRun: null == exampleRun ? _self.exampleRun : exampleRun // ignore: cast_nullable_to_non_nullable
as Localized<List<TerminalLine>>,checks: null == checks ? _self._checks : checks // ignore: cast_nullable_to_non_nullable
as List<OutputCheck>,
  ));
}

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get title {
  
  return $LocalizedCopyWith<String, $Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get explanation {
  
  return $LocalizedCopyWith<String, $Res>(_self.explanation, (value) {
    return _then(_self.copyWith(explanation: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get task {
  
  return $LocalizedCopyWith<String, $Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get starterCode {
  
  return $LocalizedCopyWith<String, $Res>(_self.starterCode, (value) {
    return _then(_self.copyWith(starterCode: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<List<String>, $Res> get hints {
  
  return $LocalizedCopyWith<List<String>, $Res>(_self.hints, (value) {
    return _then(_self.copyWith(hints: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<String, $Res> get solution {
  
  return $LocalizedCopyWith<String, $Res>(_self.solution, (value) {
    return _then(_self.copyWith(solution: value));
  });
}/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedCopyWith<List<TerminalLine>, $Res> get exampleRun {
  
  return $LocalizedCopyWith<List<TerminalLine>, $Res>(_self.exampleRun, (value) {
    return _then(_self.copyWith(exampleRun: value));
  });
}
}

// dart format on
