import 'package:bill/presentation/blocs/navigation/navigation_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationCubit = context.watch<NavigationCubit>();
    return NavigationBar(
      selectedIndex: navigationCubit.state.index,
      onDestinationSelected: (index) {
        navigationCubit.toggleNavigation(index);
      },
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.account_balance),
          label: 'Inicio',
        ),
        NavigationDestination(
          icon: Icon(Icons.credit_card),
          label: 'Suscripciones',
        ),
        NavigationDestination(icon: Icon(Icons.paid), label: 'Deudas'),
        NavigationDestination(
          icon: Icon(Icons.bar_chart),
          label: 'Estadisticas',
        ),
      ],
    );
  }
}
