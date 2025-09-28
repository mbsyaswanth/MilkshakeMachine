import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'blend_profile_model.freezed.dart';
part 'blend_profile_model.g.dart';

enum ProfileType { thickshake, milkshake, blend }

@freezed
abstract class BlendProfile with _$BlendProfile {
  const BlendProfile._();

  const factory BlendProfile({
    required String id,
    required String name,
    String? qrCodeIdentifier,
    String? description,
    String? imageUrl,
    @Default(true) bool isActive,
    @Default(1) int version,
    required ProfileType profileType,
    @Default(3000) int heaterTime,
    @Default(5000) int washingTime,
    @Default(500) int fillingTime,
    required List<BlendStep> steps,
  }) = _BlendProfile;

  factory BlendProfile.create(BlendProfile profile) {
    final uuid = Uuid();
    return BlendProfile(
      id: profile.id.isNotEmpty ? profile.id : uuid.v4(),
      qrCodeIdentifier: uuid.v4(),
      name: profile.name,
      profileType: profile.profileType,
      steps: profile.steps,
      heaterTime: profile.heaterTime,
      washingTime: profile.washingTime,
      fillingTime: profile.fillingTime,
      description: profile.description,
      imageUrl: profile.imageUrl,
      isActive: profile.isActive,
      version: profile.version,
    );
  }

  factory BlendProfile.fromJson(Map<String, Object?> json) =>
      _$BlendProfileFromJson(json);
}

@freezed
abstract class BlendStep with _$BlendStep {
  const BlendStep._();

  const factory BlendStep({
    required int stepNumber,
    @Default(0) int blendingMotorSpeed,
    @Default(0) int setPosition,
    @Default(0) int linearMotorVelocity,
    @Default(0) int dwellTime,
    @Default(false) bool heaterControlCmd,
    @Default(false) bool blendingMotorCmd,
    @Default(false) bool waterFillingCmd,
  }) = _BlendStep;

  factory BlendStep.fromJson(Map<String, Object?> json) =>
      _$BlendStepFromJson(json);
}
