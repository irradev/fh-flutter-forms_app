part of 'register_cubit.dart';

enum FormStatus { invalid, valid, validating, posting }

class RegisterFormState extends Equatable {
  final FormStatus fromStatus;
  final String username;
  final String email;
  final String password;

  const RegisterFormState({
    this.fromStatus = FormStatus.invalid,
    this.username = '',
    this.email = '',
    this.password = '',
  });

  RegisterFormState copyWith({
    FormStatus? fromStatus,
    String? username,
    String? email,
    String? password,
  }) {
    return RegisterFormState(
      fromStatus: fromStatus ?? this.fromStatus,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  List<Object> get props => [fromStatus, username, email, password];
}
