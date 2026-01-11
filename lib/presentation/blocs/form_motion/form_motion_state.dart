part of 'form_motion_cubit.dart';

class FormMotionState extends Equatable {
  final FormzSubmissionStatus status;
  final TextInput text;
  final AmountInput amount;
  final DateInput date;
  final TypeMotion motion;

  const FormMotionState({
    this.status = FormzSubmissionStatus.initial,
    this.text = const TextInput.pure(),
    this.amount = const AmountInput.pure(),
    this.date = const DateInput.pure(),
    this.motion = TypeMotion.none,
  });

  bool get isValid => text.isValid && amount.isValid && date.isValid;

  FormMotionState copyWith({
    FormzSubmissionStatus? status,
    TextInput? text,
    AmountInput? amount,
    DateInput? date,
    TypeMotion? motion,
  }) {
    return FormMotionState(
      status: status ?? this.status,
      text: text ?? this.text,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      motion: motion ?? this.motion,
    );
  }

  @override
  List<Object> get props => [status, text, amount, date, motion];
}
