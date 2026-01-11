import 'package:formz/formz.dart';

// Define input validation errors
enum AmountInputError { empty, isNumber }

// Extend FormzInput and provide the input type and error type.
class AmountInput extends FormzInput<String, AmountInputError> {
  // Call super.pure to represent an unmodified form input.
  const AmountInput.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const AmountInput.dirty({String value = ''}) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == AmountInputError.empty) return 'El campo es requerido';
    if (displayError == AmountInputError.isNumber) return 'Solo números.';
    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  AmountInputError? validator(String value) {
    if (value.trim().isEmpty) return AmountInputError.empty;
    if (int.tryParse(value.trim()) == null) return AmountInputError.isNumber;

    return null;
  }
}
