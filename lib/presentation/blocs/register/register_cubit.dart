import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterFormState> {
  RegisterCubit() : super(const RegisterFormState());

  void onSubmit() {
    // emit(state.copyWith(fromStatus: FormStatus.validating));
    print('Submit: $state');
  }

  void userNameChanged(String userName) {
    emit(state.copyWith(username: userName));
  }

  void emailChanged(String email) {
    emit(state.copyWith(email: email));
  }

  void passwordChanged(String password) {
    emit(state.copyWith(password: password));
  }

  void validateForm() {
    emit(state.copyWith(fromStatus: FormStatus.validating));
  }

  void postForm() {
    emit(state.copyWith(fromStatus: FormStatus.posting));
  }
}
