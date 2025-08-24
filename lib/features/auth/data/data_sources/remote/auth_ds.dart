 import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';

abstract class AuthDs{
  Future<AuthModel> signUp(SignupRequestModel request);
  Future <AuthModel> login({required String email, required String password});
  Future <AuthModel> forgetPass({required String email,});
  Future <AuthModel> resetCode({required String code,});
  Future <AuthModel> resetPass({required String email,required String newPass,});
 }