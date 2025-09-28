import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/state/blend_profile_state/blend_profile_provider.dart';
import 'package:swiss_milkshakes/widgets/american_captain_button.dart';

class UserDashboardPage extends ConsumerWidget {
  const UserDashboardPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(blendProfileProvider);

    void onSelectProfile(BlendProfile profile) {
      // context.go('/profiles/$profileId');
    }

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Frosty2.jpg"),
                fit: BoxFit.cover,
                opacity: 0.9,
                alignment: Alignment.centerLeft,
              ),
            ),
            child: Center(
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 90, bottom: 130),
                    child: Image.asset('assets/images/Swiss.png', width: 230),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      "Please select your blend",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 150,
                    height: 400,
                    child: ListView.builder(
                      itemCount: profiles.length,
                      itemBuilder: (context, index) {
                        final profile = profiles[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 40),
                          child: AmericanCaptainButton(
                            text: profile.name.toUpperCase(),
                            onPressed: () => onSelectProfile(profile),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: Icon(Icons.edit, color: Colors.white, size: 28),
              onPressed: () {
                context.go('/profiles');
              },
            ),
          ),
        ],
      ),
    );
  }
}
