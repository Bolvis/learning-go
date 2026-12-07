import 'package:freezed_annotation/freezed_annotation.dart';

import 'lesson.dart';
import 'localized.dart';

part 'course.freezed.dart';

/// An ordered collection of lessons, imported from a course file
/// (ADR-0016). Texts may be translated (ADR-0020).
@freezed
abstract class Course with _$Course {
  /// Creates a course.
  const factory Course({
    required String id,
    required Localized<String> title,
    required Localized<String> description,

    /// Programming language taught, e.g. `go`.
    required String programmingLanguage,

    /// Author name. Empty when unknown.
    required String author,

    /// Languages the course is fully translated into, preferred first.
    /// Empty for courses that don't declare them.
    required List<String> languages,
    required List<Lesson> lessons,
  }) = _Course;

  const Course._();

  /// The language to show this course in when the app uses
  /// [appLanguage]: the app's language if the course has it, otherwise
  /// the course's first language.
  String contentLanguage(String appLanguage) {
    if (languages.isEmpty || languages.contains(appLanguage)) {
      return appLanguage;
    }
    return languages.first;
  }
}
