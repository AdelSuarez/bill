import 'package:bill/infrastructure/inputs/inputs.dart';
import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

part 'form_motion_state.dart';

class FormMotionCubit extends Cubit<FormMotionState> {
  FormMotionCubit() : super(FormMotionState());

  void textChanged(String value) {
    final text = TextInput.dirty(value: value);
    emit(state.copyWith(text: text));
  }

  void amountChanged(String value) {
    final amount = AmountInput.dirty(value: value);
    emit(state.copyWith(amount: amount));
  }

  void dateChanged(String value) {
    final date = DateInput.dirty(value: value);
    emit(state.copyWith(date: date));
  }

  void motionChanged(TypeMotion value) {
    emit(state.copyWith(motion: value));
  }

  void resetForm() {
    emit(FormMotionState());
  }

  Future<void> submit() async {
    // Verifica los inputs para que se puedan ejecutar las validaciones
    emit(
      state.copyWith(
        text: TextInput.dirty(value: state.text.value),
        amount: AmountInput.dirty(value: state.amount.value),
        date: DateInput.dirty(value: state.date.value),
        motion: state.motion,
      ),
    );

    if (!state.isValid) return;

    try {
      // Funcionalidad para la base de datos
      emit(state.copyWith(status: FormzSubmissionStatus.success));
      print(
        '${state.text.value} - ${state.amount.value} - ${state.date.value} - ${state.motion}',
      );
    } catch (e) {
      print(e);
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }
}
