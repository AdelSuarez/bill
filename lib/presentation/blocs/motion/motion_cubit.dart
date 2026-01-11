import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'motion_state.dart';

class MotionCubit extends Cubit<MotionState> {
  MotionCubit({TypeMotion motion = TypeMotion.none})
    : super(MotionState(motion: motion));

  void toggleMotion(TypeMotion motion) {
    emit(MotionState(motion: motion));
  }

  void resetMotion() {
    emit(MotionState(motion: TypeMotion.none));
  }
}
