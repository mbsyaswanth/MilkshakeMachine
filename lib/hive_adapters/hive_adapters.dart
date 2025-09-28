import 'package:hive_ce_flutter/adapters.dart';
import 'package:swiss_milkshakes/models/blend_profile/blend_profile_model.dart';

@GenerateAdapters([
  AdapterSpec<BlendProfile>(),
  AdapterSpec<BlendStep>(),
  AdapterSpec<ProfileType>(),
])
part 'hive_adapters.g.dart';
