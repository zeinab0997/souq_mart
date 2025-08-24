import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/cache/shared_pereference.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/auth/data/data_sources/remote/auth_ds.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';
import 'package:souq_mart/features/auth/domain/repositories/auth_repo.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  AuthDs authDs;

  AuthRepoImpl(this.authDs);

  @override
  Future<Either<Failures, AuthModel>> signUp(SignupRequestModel request, String address) async {
    try {
      print(request.toJson());
      var result = await authDs.signUp(request);
      CacheHelper.saveData("user_name", result.user?.name);
      CacheHelper.saveData("email", result.user?.email);
      CacheHelper.saveData("pass", request.password);
      CacheHelper.saveData("phone", request.phone);
      CacheHelper.saveData("address", address);
      CacheHelper.saveData("token", result.token);
      return Right(result);
    } catch (e) {
      return Left(RemoteFailures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, AuthModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      var result = await authDs.login(email: email, password: password);
      CacheHelper.saveData("token", result.token);
      print(CacheHelper.getToken("token"));

      print("email: $email , password $password");

      return Right(result);
    } catch (e) {
      return Left(RemoteFailures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, AuthModel>> forgetPass({
    required String email,
  }) async {
    try {
      var result = await authDs.forgetPass(email: email);
      return Right(result);
    } catch (e) {
      return Left(RemoteFailures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, AuthModel>> resetCode({required String code}) async {
    try {
      var result = await authDs.resetCode(code: code);
      return Right(result);
    } catch (e) {
      return Left(RemoteFailures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, AuthModel>> resetPass({
    required String email,
    required String newPass,
  }) async {
    try {
      var result = await authDs.resetPass(email: email, newPass: newPass);
      return Right(result);
    } catch (e) {
      return Left(RemoteFailures(e.toString()));
    }
  }
}
