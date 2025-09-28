// lib/state/blend_profile_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/services/persistence/blend_profile_repository.dart';

part 'blend_profile_provider.g.dart';

// Private blend profile repository provider
@Riverpod(keepAlive: true)
BlendProfileRepository _blendProfileRepository(Ref ref) {
  return BlendProfileRepository();
}

@Riverpod(keepAlive: true)
class BlendProfileNotifier extends _$BlendProfileNotifier {
  // This is the initial state of our provider.
  // It's a list containing some dummy data for now.
  @override
  List<BlendProfile> build() {
    // Load profiles from the repository
    final repository = ref.watch(_blendProfileRepositoryProvider);

    // repository.deleteAllBlendProfiles(); // for testing purposes

    final profiles = repository.getAllBlendProfiles();
    if (profiles.isNotEmpty) {
      return profiles;
    }

    return [];
  }

  /// Creates a new BlendProfile and adds it to the state.
  void createProfile(BlendProfile profile) {
    final newProfile = BlendProfile.create(profile);
    state = [...state, newProfile];

    // Persist the new profile using the repository
    ref.read(_blendProfileRepositoryProvider).addBlendProfile(newProfile);
  }

  /// Updates an existing profile by replacing it with a new instance.
  void updateProfile(BlendProfile updatedProfile) {
    state = [
      for (final profile in state)
        if (profile.id == updatedProfile.id) updatedProfile else profile,
    ];

    // Persist the updated profile using the repository
    ref
        .read(_blendProfileRepositoryProvider)
        .updateBlendProfile(updatedProfile);
  }

  /// Deletes a profile by its ID.
  void deleteProfile(String profileId) {
    state = state.where((profile) => profile.id != profileId).toList();

    // Remove the profile from the repository
    ref.read(_blendProfileRepositoryProvider).deleteBlendProfile(profileId);
  }
}
