import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit({int index = 0}) : super(NavigationState(index: index));

  void toggleNavigation(int index) {
    emit(NavigationState(index: index));
  }
}
