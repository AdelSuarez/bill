import 'package:formz/formz.dart';

// Define input validation errors
enum DateInputError { empty }

// Extend FormzInput and provide the input type and error type.
class DateInput extends FormzInput<String, DateInputError> {
  // Call super.pure to represent an unmodified form input.
  const DateInput.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const DateInput.dirty({String value = ''}) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == DateInputError.empty) return 'La fecha es requerido';
    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  DateInputError? validator(String value) {
    if (value.trim().isEmpty) return DateInputError.empty;

    return null;
  }
}
