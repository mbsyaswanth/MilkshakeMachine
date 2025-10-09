import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/models/blending_state/blending_state_model.dart';
import 'package:swiss_milkshakes/state/blend_profile_state/blend_profile_provider.dart';
import 'package:swiss_milkshakes/state/blending_control_notifier/blending_control_notifier.dart';
import 'package:swiss_milkshakes/widgets/american_captain_button.dart';
import 'package:swiss_milkshakes/widgets/debug_console_widget.dart';

class UserDashboardPage extends ConsumerWidget {
  const UserDashboardPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(blendProfileProvider);

    final blendingState = ref.watch(blendingControlProvider);

    void onSelectProfile(BlendProfile profile) {
      _handleProfileClick(ref, profile);
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Container(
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
                        margin: const EdgeInsets.only(top: 60, bottom: 100),
                        child: Image.asset(
                          'assets/images/Swiss.png',
                          width: 230,
                        ),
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
                        height: 250,
                        child: Scrollbar(
                          child: ListView.builder(
                            itemCount: profiles.length,
                            itemBuilder: (context, index) {
                              final profile = profiles[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 30),
                                child: AmericanCaptainButton(
                                  text: profile.name.toUpperCase(),
                                  onPressed: () => onSelectProfile(profile),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      _buildStatusDisplay(blendingState),
                      DebugConsoleWidget(height: 90),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.edit, color: Colors.white, size: 28),
                onPressed: () {
                  context.push('/profiles');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Click Handler Function ---
  void _handleProfileClick(WidgetRef ref, BlendProfile profile) {
    // 1. Get the BlendingControlNotifier instance
    final controller = ref.read(blendingControlProvider.notifier);

    // 2. Execute the sequence
    // This calls the method that handles connect, map, send data, send start command, and monitor.
    controller.executeBlendSequence(profile);

    // Optional: Show a temporary visual indicator (e.g., a toast or snackbar)
    ScaffoldMessenger.of(
      ref.context,
    ).showSnackBar(SnackBar(content: Text('Starting ${profile.name}...')));
  }

  // --- Status Display Widget ---
  Widget _buildStatusDisplay(BlendingState state) {
    String statusText = '';
    Color statusColor = Colors.grey;

    switch (state.machineState) {
      case 0:
        statusText = 'IDLE - Ready to Blend';
        statusColor = Colors.green;
        break;
      case 1:
        statusText =
            'RUNNING: ${state.activeProfileName} (Step ${state.currentStep})';
        statusColor = Colors.blue;
        break;
      case 2:
        statusText = 'FAULT: ${state.lastError}';
        statusColor = Colors.red;
        break;
      case 3:
        statusText = 'COMPLETED!';
        statusColor = Colors.teal;
        break;
      default:
        statusText = 'Initializing...';
        statusColor = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      color: statusColor.withOpacity(0.1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              statusText,
              style: TextStyle(fontWeight: FontWeight.bold, color: statusColor),
              overflow: TextOverflow.visible,
            ),
          ),
          Text('PIC Connected: ${state.isConnected ? 'YES' : 'NO'}'),
        ],
      ),
    );
  }
}
