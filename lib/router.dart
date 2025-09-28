import 'package:go_router/go_router.dart';
import 'package:swiss_milkshakes/pages/blend_profile_details_page.dart';
import 'package:swiss_milkshakes/pages/blend_profile_list_page.dart';
import 'package:swiss_milkshakes/pages/user_dashboard_page.dart';

// GoRouter configuration
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) =>
          const UserDashboardPage(title: 'Flutter Demo Home Page'),
    ),
    GoRoute(
      path: '/profiles',
      builder: (context, state) => const BlendProfileListPage(),
      routes: [
        GoRoute(
          path: ':profileId',
          builder: (context, state) {
            final profileId = state.pathParameters['profileId'];
            return ProfileDetailsPage(profileId: profileId);
          },
        ),
      ],
    ),
  ],
);
