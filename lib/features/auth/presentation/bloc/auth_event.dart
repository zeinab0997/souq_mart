part of 'auth_bloc.dart';

abstract class AuthEvent {}

class SignupEvent extends AuthEvent {
  SignupRequestModel model;
  String address;

  SignupEvent(this.model, this.address);
}

class LoginEvent extends AuthEvent {
  String email;
  String password;

  LoginEvent({required this.email, required this.password});
}

class ForgetPasswordEvent extends AuthEvent {
  String email;

  ForgetPasswordEvent({required this.email});
}

class VerifyResetCodeEvent extends AuthEvent {
  String code;

  VerifyResetCodeEvent({required this.code});
}

class ResetPassEvent extends AuthEvent {
  String email;
  String newPass;

  ResetPassEvent({required this.email, required this.newPass});
}
