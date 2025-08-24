import 'package:dartz/dartz.dart';
import 'package:souq_mart/core/errors/failures.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';

abstract class AuthRepo{
  Future<Either<Failures, AuthModel>> signUp(SignupRequestModel request, String address);
  Future<Either<Failures, AuthModel>> login({required String email, required String password});
  Future<Either<Failures, AuthModel>> forgetPass({required String email,});
  Future<Either<Failures, AuthModel>> resetCode({required String code,});
  Future<Either<Failures, AuthModel>> resetPass({required String email, required String newPass,});
}