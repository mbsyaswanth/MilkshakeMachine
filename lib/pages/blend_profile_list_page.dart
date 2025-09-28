import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:swiss_milkshakes/state/blend_profile_state/blend_profile_provider.dart';

class BlendProfileListPage extends ConsumerWidget {
  const BlendProfileListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the provider to get the list of profiles
    final profiles = ref.watch(blendProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Blend Profiles'), centerTitle: true),
      body: profiles.isEmpty
          ? const Center(
              child: Text(
                'No profiles found.\nPress the + button to create one!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: profiles.length,
              itemBuilder: (context, index) {
                final profile = profiles[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: const Icon(Icons.tune, color: Colors.blue),
                    title: Text(
                      profile.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Type: ${profile.profileType.name}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Navigate to the details screen for this profile
                      context.go('/profiles/${profile.id}');
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to the create profile screen
          context.go('/profiles/new');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
