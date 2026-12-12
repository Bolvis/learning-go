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
    title: $checkedConvert(
      'title',
      (v) => const LocalizedTextConverter().fromJson(v as Object),
    ),
    explanation: $checkedConvert(
      'explanation',
      (v) => const LocalizedTextConverter().fromJson(v as Object),
    ),
    task: $checkedConvert(
      'task',
      (v) => const LocalizedTextConverter().fromJson(v as Object),
    ),
    starterCode: $checkedConvert(
      'starterCode',
      (v) =>
          v == null ? {} : const LocalizedTextConverter().fromJson(v as Object),
    ),
    hints: $checkedConvert(
      'hints',
      (v) => v == null
          ? {}
          : const LocalizedLinesConverter().fromJson(v as Object),
    ),
    solution: $checkedConvert(
      'solution',
      (v) =>
          v == null ? {} : const LocalizedTextConverter().fromJson(v as Object),
    ),
    exampleRun: $checkedConvert(
      'exampleRun',
      (v) => v == null
          ? {}
          : const LocalizedLinesConverter().fromJson(v as Object),
    ),
    checks: $checkedConvert(
      'checks',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => CheckFileModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    ),
  );
  return val;
});
