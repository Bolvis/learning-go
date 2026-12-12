// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckFileModel _$CheckFileModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CheckFileModel', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['expectedOutput'],
        disallowNullValues: const ['expectedOutput'],
      );
      final val = CheckFileModel(
        input: $checkedConvert(
          'input',
          (v) => v == null
              ? {}
              : const LocalizedTextConverter().fromJson(v as Object),
        ),
        expectedOutput: $checkedConvert(
          'expectedOutput',
          (v) => const LocalizedTextConverter().fromJson(v as Object),
        ),
      );
      return val;
    });
