// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LessonFileModel _$LessonFileModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('LessonFileModel', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'title', 'explanation', 'task'],
    disallowNullValues: const ['id', 'title', 'explanation', 'task'],
  );
  final val = LessonFileModel(
    id: $checkedConvert('id', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    explanation: $checkedConvert(
      'explanation',
      (v) => const MultilineTextConverter().fromJson(v as Object),
    ),
    task: $checkedConvert(
      'task',
      (v) => const MultilineTextConverter().fromJson(v as Object),
    ),
    starterCode: $checkedConvert(
      'starterCode',
      (v) =>
          v == null ? '' : const MultilineTextConverter().fromJson(v as Object),
    ),
    hints: $checkedConvert(
      'hints',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    ),
    solution: $checkedConvert(
      'solution',
      (v) =>
          v == null ? '' : const MultilineTextConverter().fromJson(v as Object),
    ),
    exampleRun: $checkedConvert(
      'exampleRun',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    ),
  );
  return val;
});
