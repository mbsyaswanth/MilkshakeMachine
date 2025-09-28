import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:swiss_milkshakes/constants.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';

class BlendProfileRepository {
  final Box<BlendProfile> _blendProfileBox = Hive.box<BlendProfile>(
    hiveBlendProfilesBox,
  );

  /// Retrieves a blend profile by its ID from the Hive box.
  Future<BlendProfile?> getBlendProfile(String id) async {
    return _blendProfileBox.get(id);
  }

  /// Retrieves all blend profiles from the Hive box.
  List<BlendProfile> getAllBlendProfiles() {
    return _blendProfileBox.values.toList();
  }

  /// Adds a new blend profile to the Hive box.
  Future<void> addBlendProfile(BlendProfile profile) async {
    await _blendProfileBox.put(profile.id, profile);
  }

  /// Updates an existing blend profile in the Hive box.
  Future<void> updateBlendProfile(BlendProfile profile) async {
    await _blendProfileBox.put(profile.id, profile);
  }

  /// Updates all the blend profiles in the Hive box.
  Future<void> updateAllBlendProfiles(List<BlendProfile> profiles) async {
    final Map<String, BlendProfile> profileMap = {
      for (var profile in profiles) profile.id: profile,
    };
    await _blendProfileBox.putAll(profileMap);
  }

  /// Add new step to existing blend profile in the Hive box.
  Future<void> addStepToBlendProfile(String profileId, BlendStep step) async {
    final profile = _blendProfileBox.get(profileId);
    if (profile != null) {
      final updatedSteps = profile.steps.toList();
      updatedSteps.add(step);

      final updatedProfile = profile.copyWith(steps: updatedSteps);

      await _blendProfileBox.put(profileId, updatedProfile);
    }
  }

  /// Update existing step in blend profile in the Hive box.
  Future<void> updateStepInBlendProfile(
    String profileId,
    int stepIndex,
    BlendStep updatedStep,
  ) async {
    final profile = _blendProfileBox.get(profileId);
    if (profile != null && stepIndex >= 0 && stepIndex < profile.steps.length) {
      final updatedSteps = profile.steps.toList();
      updatedSteps[stepIndex] = updatedStep;
      final updatedProfile = profile.copyWith(steps: updatedSteps);
      await _blendProfileBox.put(profileId, updatedProfile);
    }
  }

  /// Remove step from existing blend profile in the Hive box.
  Future<void> removeStepFromBlendProfile(
    String profileId,
    int stepIndex,
  ) async {
    final profile = _blendProfileBox.get(profileId);
    if (profile != null && stepIndex >= 0 && stepIndex < profile.steps.length) {
      final updatedSteps = profile.steps.toList();
      updatedSteps.removeAt(stepIndex);
      final updatedProfile = profile.copyWith(steps: updatedSteps);
      await _blendProfileBox.put(profileId, updatedProfile);
    }
  }

  /// Deletes a blend profile from the Hive box by its ID.
  Future<void> deleteBlendProfile(String id) async {
    await _blendProfileBox.delete(id);
  }

  // Deletes all blend profiles from the Hive box.
  Future<void> deleteAllBlendProfiles() async {
    await _blendProfileBox.clear();
  }
}
