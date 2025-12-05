import 'package:formz/formz.dart';

enum PasswordInputError { empty, length }

class PasswordInput extends FormzInput<String, PasswordInputError> {
  const PasswordInput.pure() : super.pure('');

  const PasswordInput.dirty({String value = ''}) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;

    if (displayError == PasswordInputError.empty) return 'Password is required';
    if (displayError == PasswordInputError.length) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  @override
  PasswordInputError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return PasswordInputError.empty;
    if (value.length < 6) return PasswordInputError.length;

    return null;
  }
}
