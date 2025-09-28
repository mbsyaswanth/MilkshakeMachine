// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blend_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BlendProfile _$BlendProfileFromJson(Map<String, dynamic> json) =>
    _BlendProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      qrCodeIdentifier: json['qrCodeIdentifier'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      version: (json['version'] as num?)?.toInt() ?? 1,
      profileType: $enumDecode(_$ProfileTypeEnumMap, json['profileType']),
      heaterTime: (json['heaterTime'] as num?)?.toInt() ?? 3000,
      washingTime: (json['washingTime'] as num?)?.toInt() ?? 5000,
      fillingTime: (json['fillingTime'] as num?)?.toInt() ?? 500,
      steps: (json['steps'] as List<dynamic>)
          .map((e) => BlendStep.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BlendProfileToJson(_BlendProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'qrCodeIdentifier': instance.qrCodeIdentifier,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'isActive': instance.isActive,
      'version': instance.version,
      'profileType': _$ProfileTypeEnumMap[instance.profileType]!,
      'heaterTime': instance.heaterTime,
      'washingTime': instance.washingTime,
      'fillingTime': instance.fillingTime,
      'steps': instance.steps,
    };

const _$ProfileTypeEnumMap = {
  ProfileType.thickshake: 'thickshake',
  ProfileType.milkshake: 'milkshake',
  ProfileType.blend: 'blend',
};

_BlendStep _$BlendStepFromJson(Map<String, dynamic> json) => _BlendStep(
  stepNumber: (json['stepNumber'] as num).toInt(),
  blendingMotorSpeed: (json['blendingMotorSpeed'] as num?)?.toInt() ?? 0,
  setPosition: (json['setPosition'] as num?)?.toInt() ?? 0,
  linearMotorVelocity: (json['linearMotorVelocity'] as num?)?.toInt() ?? 0,
  dwellTime: (json['dwellTime'] as num?)?.toInt() ?? 0,
  heaterControlCmd: json['heaterControlCmd'] as bool? ?? false,
  blendingMotorCmd: json['blendingMotorCmd'] as bool? ?? false,
  waterFillingCmd: json['waterFillingCmd'] as bool? ?? false,
);

Map<String, dynamic> _$BlendStepToJson(_BlendStep instance) =>
    <String, dynamic>{
      'stepNumber': instance.stepNumber,
      'blendingMotorSpeed': instance.blendingMotorSpeed,
      'setPosition': instance.setPosition,
      'linearMotorVelocity': instance.linearMotorVelocity,
      'dwellTime': instance.dwellTime,
      'heaterControlCmd': instance.heaterControlCmd,
      'blendingMotorCmd': instance.blendingMotorCmd,
      'waterFillingCmd': instance.waterFillingCmd,
    };
