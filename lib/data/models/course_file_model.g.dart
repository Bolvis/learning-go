// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseFileModel _$CourseFileModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CourseFileModel', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'schemaVersion',
      'id',
      'title',
      'programmingLanguage',
      'lessons',
    ],
    disallowNullValues: const [
      'schemaVersion',
      'id',
      'title',
      'programmingLanguage',
      'lessons',
    ],
  );
  final val = CourseFileModel(
    schemaVersion: $checkedConvert('schemaVersion', (v) => (v as num).toInt()),
    id: $checkedConvert('id', (v) => v as String),
    title: $checkedConvert(
      'title',
      (v) => const LocalizedTextConverter().fromJson(v as Object),
    ),
    description: $checkedConvert(
      'description',
      (v) =>
          v == null ? {} : const LocalizedTextConverter().fromJson(v as Object),
    ),
    programmingLanguage: $checkedConvert(
      'programmingLanguage',
      (v) => v as String,
    ),
    author: $checkedConvert('author', (v) => v as String? ?? ''),
    languages: $checkedConvert(
      'languages',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    ),
    lessons: $checkedConvert(
      'lessons',
      (v) => (v as List<dynamic>)
          .map((e) => LessonFileModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});
