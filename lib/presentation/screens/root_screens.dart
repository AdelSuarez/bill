import 'package:bill/presentation/blocs/form_motion/form_motion_cubit.dart';
import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:bill/presentation/blocs/navigation/navigation_cubit.dart';
import 'package:bill/presentation/screens/screens.dart';
import 'package:bill/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final screens = <Widget>[
  HomeScreens(),
  SuscriptionScreens(),
  DebtsScreens(),
  StatisticsScreens(),
];

class RootScreens extends StatelessWidget {
  static const name = "root-screen";
  const RootScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationCubit = context.watch<NavigationCubit>();
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: navigationCubit.state.index,
          children: screens,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          switch (navigationCubit.state.index) {
            case 0:
              showModalBottomSheet(
                isScrollControlled: true,
                useSafeArea: true,
                context: context,
                builder: (context) {
                  return MovementSelectionWidget();
                },
              ).whenComplete(() {
                if (context.mounted) {
                  context.read<MotionCubit>().resetMotion();
                  context.read<FormMotionCubit>().resetForm();
                }
              });
          }
        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}
