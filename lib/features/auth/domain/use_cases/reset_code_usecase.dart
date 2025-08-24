import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/domain/repositories/auth_repo.dart';

@injectable
class ResetCodeUseCase{
  AuthRepo authRepo;

  ResetCodeUseCase(this.authRepo);

  Future<Either<Failures, AuthModel>>call(String code){
    return authRepo.resetCode(code: code);
  }
}