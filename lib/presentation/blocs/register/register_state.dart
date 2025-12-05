part of 'register_cubit.dart';

enum FormStatus { invalid, valid, validating, posting }

class RegisterFormState extends Equatable {
  final FormStatus fromStatus;
  final bool isValid;
  final UsernameInput username;
  final EmailInput email;
  final PasswordInput password;

  const RegisterFormState({
    this.fromStatus = FormStatus.invalid,
    this.isValid = false,
    this.username = const UsernameInput.pure(),
    this.email = const EmailInput.pure(),
    this.password = const PasswordInput.pure(),
  });

  RegisterFormState copyWith({
    FormStatus? fromStatus,
    bool? isValid,
    UsernameInput? username,
    EmailInput? email,
    PasswordInput? password,
  }) {
    return RegisterFormState(
      fromStatus: fromStatus ?? this.fromStatus,
      isValid: isValid ?? this.isValid,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  List<Object> get props => [fromStatus, isValid, username, email, password];
}
