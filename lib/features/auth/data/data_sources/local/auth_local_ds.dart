 import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';

abstract class AuthLocalDs{
  Future<AuthModel>signUp(SignupRequestModel request);
 }