import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';
import 'package:souq_mart/features/auth/domain/repositories/auth_repo.dart';

@injectable
class SignUpUseCase {
  AuthRepo authRepo;

  SignUpUseCase(this.authRepo);

  Future<Either<Failures, AuthModel>> call({required SignupRequestModel request, required String address}) {
    return authRepo.signUp(request, address);
  }
}
