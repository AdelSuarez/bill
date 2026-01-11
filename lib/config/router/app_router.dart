import 'package:bill/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: RootScreens.name,
      builder: (context, state) => RootScreens(),
    ),

    GoRoute(
      path: '/setting',
      name: SettingScreens.name,
      builder: (context, state) => SettingScreens(),
    ),
  ],
);
