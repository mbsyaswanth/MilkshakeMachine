import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:swiss_milkshakes/constants.dart';
import 'package:swiss_milkshakes/data/default_profiles_data.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';
import 'package:swiss_milkshakes/router.dart';

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:swiss_milkshakes/hive_adapters/hive_registrar.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Set the app to a fullscreen, immersive mode
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  // Optional: Set preferred device orientations if needed
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // 2. Initialize Hive (finds the correct storage path on device)
  await Hive.initFlutter();

  // 3. Register the generated adapters for your custom classes
  Hive.registerAdapters();

  // 4. Open the Hive box (database) where you'll store your data
  await Hive.openBox<BlendProfile>(hiveBlendProfilesBox);

  // 5. Fill the box with default profiles if it's empty
  final blendProfileBox = Hive.box<BlendProfile>(hiveBlendProfilesBox);
  if (blendProfileBox.isEmpty) {
    // Add default profiles here if needed
    final List<BlendProfile> defaultProfiles = getDefaultProfiles();
    final Map<String, BlendProfile> profileMap = {
      for (var profile in defaultProfiles) profile.id: profile,
    };
    await blendProfileBox.putAll(profileMap);
    print('Default profiles added to Hive box.');
  }

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 236, 60, 60),
        ),
      ),
      routerConfig: router,
    );
  }
}
