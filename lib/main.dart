import 'package:bill/config/router/app_router.dart';
import 'package:bill/config/theme/app_theme.dart';
import 'package:bill/presentation/blocs/form_motion/form_motion_cubit.dart';
import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:bill/presentation/blocs/navigation/navigation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() => runApp(
  MultiBlocListener(
    listeners: [
      BlocProvider(create: (_) => NavigationCubit()),
      BlocProvider(create: (_) => MotionCubit()),
      BlocProvider(create: (_) => FormMotionCubit()),
    ],
    child: MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Bill',
      routerConfig: appRouter,
      theme: AppTheme().getTheme(),
    );
  }
}
