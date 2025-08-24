part of 'auth_bloc.dart';

enum RequestState { init, loading, success, error }

class AuthState {
  AuthModel? signupModel;
  AuthModel? loginModel;
  AuthModel? forgetPassModel;
  AuthModel? resetCodeModel;
  AuthModel? resetPassModel;
  String? email;
  RequestState? signupRequestState;
  RequestState? loginRequestState;
  RequestState? forgetPassRequestState;
  RequestState? resetCodeRequestState;
  RequestState? resetPassRequestState;
  Failures? failures;

  AuthState({
    this.failures,
    this.signupRequestState,
    this.loginRequestState,
    this.forgetPassRequestState,
    this.resetCodeRequestState,
    this.resetPassRequestState,
    this.signupModel,
    this.loginModel,
    this.forgetPassModel,
    this.resetCodeModel,
    this.resetPassModel,
    this.email
  });

  AuthState copyWith({
    AuthModel? signupModel,
    AuthModel? loginModel,
    AuthModel? forgetPassModel,
    AuthModel? resetCodeModel,
    AuthModel? resetPassModel,
    String? email,
    RequestState? signupRequestState,
    RequestState? loginRequestState,
    RequestState? forgetPassRequestState,
    RequestState? resetCodeRequestState,
    RequestState? resetPassRequestState,
    Failures? failures,
  }) {
    return AuthState(
      signupModel: signupModel ?? this.signupModel,
      loginModel: loginModel ?? this.loginModel,
      forgetPassModel: forgetPassModel ?? this.forgetPassModel,
      resetCodeModel: resetCodeModel ?? this.resetCodeModel,
      resetPassModel: resetPassModel ?? this.resetPassModel,
      email: email?? this.email,
      signupRequestState: signupRequestState ?? this.signupRequestState,
      loginRequestState: loginRequestState ?? this.loginRequestState,

      forgetPassRequestState:
          forgetPassRequestState ?? this.forgetPassRequestState,
      resetCodeRequestState:
          resetCodeRequestState ?? this.resetCodeRequestState,
      resetPassRequestState:
          resetPassRequestState ?? this.resetPassRequestState,
      failures: failures ?? this.failures,
    );
  }
}

final class AuthInitial extends AuthState {
  AuthInitial()
    : super(
        signupRequestState: RequestState.init,
        loginRequestState: RequestState.init,
        forgetPassRequestState: RequestState.init,
        resetCodeRequestState: RequestState.init,
        resetPassRequestState: RequestState.init,
      );
}
