import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:uuid/uuid.dart';

// Assuming BlendProfile, BlendStep, and ProfileType are defined as in your prompt.

// Helper function to create a new profile with a generated ID and UUID for identifier
BlendProfile _createNewProfile(BlendProfile profile) {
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

// --- Data Extraction & Initialization ---

// 1. Milkshake Profile Initialization
final BlendProfile milkshakeProfile = _createNewProfile(
  const BlendProfile(
    id: 'milkshake_default',
    name: 'Milkshake',
    profileType: ProfileType.milkshake,
    heaterTime: 3000, // ms
    washingTime: 5000, // ms
    fillingTime: 500, // ms
    steps: [
      BlendStep(
        stepNumber: 1,
        blendingMotorSpeed: 2000, // rpm
        setPosition: 222, // mm
        linearMotorVelocity: 35, // rpm
        dwellTime: 100, // ms
        heaterControlCmd: true, // ON
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 2,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false, // OFF
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 3,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: false, // OFF
        waterFillingCmd: true, // ON
      ),
      BlendStep(
        stepNumber: 4,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 5,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 6,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 7,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 8,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
      BlendStep(
        stepNumber: 9,
        blendingMotorSpeed: 0,
        setPosition: 234,
        linearMotorVelocity: 35,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true, // ON
        waterFillingCmd: false, // OFF
      ),
    ],
  ),
);

// 2. Thickshake Profile Initialization (Assuming same mechanical steps as Milkshake, only controls/times might differ)
// *Note: The Thickshake Profile image shows a different Filling Time, but the steps are visually identical to Milkshake in the motion profile*
final BlendProfile thickshakeProfile = _createNewProfile(
  const BlendProfile(
    id: 'thickshake_default',
    name: 'Thickshake',
    profileType: ProfileType.thickshake,
    heaterTime: 3000,
    washingTime: 5000,
    fillingTime:
        300, // Different from Milkshake, based on visual inspection of the image
    steps: [
      BlendStep(
        stepNumber: 1,
        blendingMotorSpeed: 2000,
        setPosition: 222,
        linearMotorVelocity: 35,
        dwellTime: 100,
        heaterControlCmd: true,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 2,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 3,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: false,
        waterFillingCmd: true,
      ),
      BlendStep(
        stepNumber: 4,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 5,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 6,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 7,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 8,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 9,
        blendingMotorSpeed: 0,
        setPosition: 234,
        linearMotorVelocity: 35,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
    ],
  ),
);

// 3. Blend Profile Initialization
// *Note: The Blend Profile image shows different Heater Time and Washing Time values*
final BlendProfile blendProfile = _createNewProfile(
  const BlendProfile(
    id: 'blend_default',
    name: 'Blend',
    profileType: ProfileType.blend,
    heaterTime: 5000, // Different from Milkshake
    washingTime: 2000, // Different from Milkshake
    fillingTime: 0, // 0 is visually represented in the image for Filling Time
    steps: [
      BlendStep(
        stepNumber: 1,
        blendingMotorSpeed: 2000,
        setPosition: 222,
        linearMotorVelocity: 35,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 2,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: false,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 3,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 4,
        blendingMotorSpeed: 2000,
        setPosition: 260,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 5,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 6,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 7,
        blendingMotorSpeed: 2000,
        setPosition: 278,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: true,
      ),
      BlendStep(
        stepNumber: 8,
        blendingMotorSpeed: 2000,
        setPosition: 234,
        linearMotorVelocity: 15,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: false,
      ),
      BlendStep(
        stepNumber: 9,
        blendingMotorSpeed: 0,
        setPosition: 234,
        linearMotorVelocity: 35,
        dwellTime: 100,
        heaterControlCmd: false,
        blendingMotorCmd: true,
        waterFillingCmd: true,
      ),
    ],
  ),
);

// List of all default profiles
final List<BlendProfile> _defaultProfiles = [
  milkshakeProfile,
  thickshakeProfile,
  blendProfile,
];

List<BlendProfile> getDefaultProfiles() {
  return _defaultProfiles;
}
