import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';
import 'package:souq_mart/features/auth/domain/use_cases/forget_pass_usecase.dart';
import 'package:souq_mart/features/auth/domain/use_cases/login_usecase.dart';
import 'package:souq_mart/features/auth/domain/use_cases/reset_code_usecase.dart';
import 'package:souq_mart/features/auth/domain/use_cases/reset_pass_usecase.dart';
import 'package:souq_mart/features/auth/domain/use_cases/signup_usecase.dart';

part 'auth_event.dart';

part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  SignUpUseCase signUpUseCase;
  LoginUseCase loginUseCase;
  ForgetPassUseCase forgetPassUseCase;
  ResetCodeUseCase resetCodeUseCase;
  ResetPassUseCase resetPassUseCase;

  AuthBloc(
    this.signUpUseCase,
    this.loginUseCase,
    this.forgetPassUseCase,
    this.resetCodeUseCase,
    this.resetPassUseCase,
  ) : super(AuthInitial()) {
    on<SignupEvent>((event, emit) async {
      emit(state.copyWith(signupRequestState: RequestState.loading));
      var result = await signUpUseCase.call(request: event.model, address: event.address);
      result.fold(
        (error) {
          print("error: ${error.message}");
          emit(
            state.copyWith(
              signupRequestState: RequestState.error,
              failures: error,
            ),
          );
        },
        (data) {
          print(data.message);
          emit(
            state.copyWith(
              signupRequestState: RequestState.success,
              signupModel: data,
            ),
          );
        },
      );
    });

    on<LoginEvent>((event, emit) async {
      emit(state.copyWith(loginRequestState: RequestState.loading));
      var result = await loginUseCase.call(
        email: event.email,
        password: event.password,
      );

      result.fold(
        (error) {
          print("error: ${error.message}");
          emit(
            state.copyWith(
              loginRequestState: RequestState.error,
              failures: error,
            ),
          );
        },
        (data) {
          print(data.message);
          emit(
            state.copyWith(
              loginRequestState: RequestState.success,
              loginModel: data,
            ),
          );
        },
      );
    });

    on<ForgetPasswordEvent>((event, emit) async {
      emit(state.copyWith(forgetPassRequestState: RequestState.loading));
      var result = await forgetPassUseCase.call(event.email);

      result.fold(
        (error) {
          print("error: ${error.message}");
          emit(
            state.copyWith(
              forgetPassRequestState: RequestState.error,
              failures: error,
            ),
          );
        },
        (data) {
          print(data.message);
          emit(
            state.copyWith(
              forgetPassRequestState: RequestState.success,
              forgetPassModel: data,
              email: event.email
            ),
          );
        },
      );
    });

    on<VerifyResetCodeEvent>((event, emit) async {
      emit(state.copyWith(resetCodeRequestState: RequestState.loading));

      var result = await resetCodeUseCase.call(event.code);

      result.fold(
        (error) {
          emit(
            state.copyWith(
              resetCodeRequestState: RequestState.error,
              failures: error,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              resetCodeRequestState: RequestState.success,
              resetCodeModel: data,
            ),
          );
        },
      );
    });

    on<ResetPassEvent>((event, emit) async {
      emit(state.copyWith(resetCodeRequestState: RequestState.loading));
      var result = await resetPassUseCase.call(event.newPass, event.email);
      result.fold(
        (error) {
          emit(
            state.copyWith(
              resetPassRequestState: RequestState.error,
              failures: error,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              resetPassRequestState: RequestState.success,
              resetPassModel: data,
            ),
          );
        },
      );
    });
  }
}
