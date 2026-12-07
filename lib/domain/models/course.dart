import 'package:freezed_annotation/freezed_annotation.dart';

import 'lesson.dart';

part 'course.freezed.dart';

/// An ordered collection of lessons, imported from a course file
/// (see ADR-0016).
@freezed
abstract class Course with _$Course {
  /// Creates a course.
  const factory Course({
    required String id,
    required String title,
    required String description,

    /// Programming language taught, e.g. `go`.
    required String programmingLanguage,

    /// Author name. Empty when unknown.
    required String author,
    required List<Lesson> lessons,
  }) = _Course;
}
